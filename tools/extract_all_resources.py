#!/usr/bin/env python3
"""Extract all payloads from the repository's Windows RES files.

The input files use the compiled Windows RES container format.  This script
writes each distinct payload once, using its SHA-256 digest as its filename,
and writes a manifest row for every resource entry.  Duplicate entries therefore
remain visible in the manifest without duplicating their bytes on disk.

Friendly copies are also produced for the resource types used by this project:
RT_GROUP_ICON -> ICO, RT_BITMAP -> BMP, and PNG payloads -> PNG.  The original
payload is always retained as well (PNG exports are identical to their payload,
so those two outputs share a file).

No third-party packages are required.
"""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import shutil
import struct
import sys
from dataclasses import dataclass
from pathlib import Path
from typing import Union


ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "Extracted"
PNG_SIGNATURE = b"\x89PNG\r\n\x1a\n"

# Numeric resource type IDs from WinUser.h.  Unknown IDs are retained as numbers.
RESOURCE_TYPES = {
    1: "CURSOR",
    2: "BITMAP",
    3: "ICON",
    4: "MENU",
    5: "DIALOG",
    6: "STRING",
    7: "FONTDIR",
    8: "FONT",
    9: "ACCELERATOR",
    10: "RCDATA",
    11: "MESSAGETABLE",
    12: "GROUP_CURSOR",
    14: "GROUP_ICON",
    16: "VERSION",
    17: "DLGINCLUDE",
    18: "PLUGPLAY",
    19: "VXD",
    20: "ANICURSOR",
    21: "ANIICON",
    22: "HTML",
    23: "MANIFEST",
}

Identifier = Union[int, str]


class ResFormatError(ValueError):
    """Raised when a RES container is malformed or truncated."""


@dataclass(frozen=True)
class Resource:
    type: Identifier
    name: Identifier
    language: int
    data: bytes
    offset: int
    header_size: int
    data_version: int
    memory_flags: int
    version: int
    characteristics: int


def align4(value: int) -> int:
    return (value + 3) & ~3


def read_identifier(data: bytes, pos: int, limit: int) -> tuple[Identifier, int]:
    """Read a RES ordinal or null-terminated UTF-16 identifier."""
    if pos + 2 > limit:
        raise ResFormatError("truncated resource identifier")
    first = struct.unpack_from("<H", data, pos)[0]
    if first == 0xFFFF:
        if pos + 4 > limit:
            raise ResFormatError("truncated ordinal resource identifier")
        return struct.unpack_from("<H", data, pos + 2)[0], pos + 4

    start = pos
    while pos + 2 <= limit:
        char = struct.unpack_from("<H", data, pos)[0]
        pos += 2
        if char == 0:
            return data[start : pos - 2].decode("utf-16le", errors="replace"), pos
    raise ResFormatError("unterminated string resource identifier")


def parse_res(path: Path) -> list[Resource]:
    """Parse all non-null entries in one compiled RES file."""
    data = path.read_bytes()
    pos = 0
    resources: list[Resource] = []

    while pos < len(data):
        # RES files can have up to three zero padding bytes at end of file.
        if not any(data[pos:]):
            break
        if pos + 8 > len(data):
            raise ResFormatError(f"truncated entry header at offset 0x{pos:X}")

        entry_start = pos
        data_size, header_size = struct.unpack_from("<II", data, pos)
        header_end = entry_start + header_size
        if header_size < 8 or header_end > len(data):
            raise ResFormatError(
                f"invalid header size {header_size} at offset 0x{entry_start:X}"
            )
        data_start = header_end
        data_end = data_start + data_size
        if data_end > len(data):
            raise ResFormatError(
                f"resource data exceeds file at offset 0x{entry_start:X}"
            )

        p = entry_start + 8
        resource_type, p = read_identifier(data, p, header_end)
        resource_name, p = read_identifier(data, p, header_end)
        p = align4(p)
        if p + 16 > header_end:
            raise ResFormatError(f"truncated fixed header at offset 0x{entry_start:X}")

        data_version = struct.unpack_from("<I", data, p)[0]
        p += 4
        memory_flags, language = struct.unpack_from("<HH", data, p)
        p += 4
        version, characteristics = struct.unpack_from("<II", data, p)

        # The first all-zero entry is the conventional RES null header, not a
        # resource that should be exported.
        if not (resource_type == 0 and resource_name == 0 and data_size == 0):
            resources.append(
                Resource(
                    type=resource_type,
                    name=resource_name,
                    language=language,
                    data=data[data_start:data_end],
                    offset=entry_start,
                    header_size=header_size,
                    data_version=data_version,
                    memory_flags=memory_flags,
                    version=version,
                    characteristics=characteristics,
                )
            )

        next_pos = align4(data_end)
        if next_pos > len(data):
            if any(data[data_end:]):
                raise ResFormatError(f"invalid padding at offset 0x{data_end:X}")
            next_pos = len(data)
        if next_pos <= entry_start:
            raise ResFormatError(f"entry did not advance at offset 0x{entry_start:X}")
        pos = next_pos

    return resources


def resource_type_label(resource_type: Identifier) -> str:
    if isinstance(resource_type, int):
        name = RESOURCE_TYPES.get(resource_type)
        return f"RT_{name}" if name else f"RT_{resource_type}"
    return str(resource_type)


def make_ico(group_data: bytes, icons: dict[int, bytes]) -> tuple[bytes, list[str]]:
    """Convert a GRPICONDIR payload and its RT_ICON images to an ICO file."""
    if len(group_data) < 6:
        raise ValueError("icon group header is truncated")
    reserved, icon_type, count = struct.unpack_from("<HHH", group_data, 0)
    if reserved != 0 or icon_type != 1 or count == 0:
        raise ValueError("not a non-empty icon group")
    if len(group_data) < 6 + count * 14:
        raise ValueError("icon group entries are truncated")

    output = bytearray(struct.pack("<HHH", 0, 1, count))
    images: list[bytes] = []
    image_offset = 6 + count * 16
    warnings: list[str] = []

    for index in range(count):
        entry_offset = 6 + index * 14
        (
            width,
            height,
            color_count,
            reserved_byte,
            planes,
            bits,
            recorded_size,
            icon_id,
        ) = struct.unpack_from("<BBBBHHIH", group_data, entry_offset)
        if icon_id not in icons:
            raise ValueError(f"missing RT_ICON resource ID {icon_id}")
        image = icons[icon_id]
        if recorded_size != len(image):
            warnings.append(
                f"entry {index + 1}: recorded size {recorded_size} replaced by "
                f"actual size {len(image)}"
            )
        output.extend(
            struct.pack(
                "<BBBBHHII",
                width,
                height,
                color_count,
                reserved_byte,
                planes,
                bits,
                len(image),
                image_offset,
            )
        )
        images.append(image)
        image_offset += len(image)

    for image in images:
        output.extend(image)
    return bytes(output), warnings


def dib_to_bmp(data: bytes) -> bytes:
    """Add a BITMAPFILEHEADER to a DIB payload.

    The project currently contains 40-byte BITMAPINFOHEADER DIBs with BI_RGB
    pixels.  The additional header-size handling makes the converter useful for
    other common DIB variants too, while malformed inputs are reported rather
    than silently producing a corrupt BMP.
    """
    if len(data) < 4:
        raise ValueError("DIB header is truncated")
    header_size = struct.unpack_from("<I", data, 0)[0]

    if header_size == 12:  # BITMAPCOREHEADER / OS/2
        if len(data) < 12:
            raise ValueError("BITMAPCOREHEADER is truncated")
        bits = struct.unpack_from("<H", data, 10)[0]
        palette_entry_size = 3
        palette_count = (1 << bits) if bits <= 8 else 0
        compression = 0
        mask_size = 0
    elif header_size >= 40:  # BITMAPINFOHEADER and later variants
        if len(data) < header_size:
            raise ValueError("DIB header is truncated")
        bits = struct.unpack_from("<H", data, 14)[0]
        compression = struct.unpack_from("<I", data, 16)[0]
        colors_used = struct.unpack_from("<I", data, 32)[0]
        palette_entry_size = 4
        palette_count = colors_used or ((1 << bits) if bits <= 8 else 0)
        # BI_BITFIELDS with a 40-byte header stores its masks after the header.
        # Later headers embed the masks in the header itself.
        mask_size = 12 if compression == 3 and header_size == 40 else 0
    else:
        raise ValueError(f"unsupported DIB header size {header_size}")

    pixel_offset = 14 + header_size + palette_count * palette_entry_size + mask_size
    file_size = 14 + len(data)
    if pixel_offset > file_size:
        raise ValueError("DIB palette/mask data exceeds the payload")
    if file_size > 0xFFFFFFFF or pixel_offset > 0xFFFFFFFF:
        raise ValueError("BMP is too large for its file header")

    # bfSize includes the 14-byte file header and the complete DIB payload.
    return b"BM" + struct.pack("<IHHI", file_size, 0, 0, pixel_offset) + data


def is_png(data: bytes) -> bool:
    return data.startswith(PNG_SIGNATURE)


def source_files() -> list[Path]:
    """Find source RES files, excluding Git and generated output."""
    return sorted(
        (
            path
            for path in ROOT.rglob("*.res")
            if ".git" not in path.parts and OUTPUT not in path.parents
        ),
        key=lambda path: path.relative_to(ROOT).as_posix(),
    )


def clean_generated_output() -> None:
    """Remove only files/directories owned by this extractor."""
    for name in ("payloads", "icons", "bitmaps", "images"):
        shutil.rmtree(OUTPUT / name, ignore_errors=True)
    for name in ("manifest.csv", "summary.json", "README.md"):
        try:
            (OUTPUT / name).unlink()
        except FileNotFoundError:
            pass


def store_file(relative: Path, data: bytes, written: set[Path]) -> str:
    """Write a generated file once and return its repository-relative POSIX path."""
    if relative in written:
        return (Path("Extracted") / relative).as_posix()
    destination = OUTPUT / relative
    destination.parent.mkdir(parents=True, exist_ok=True)
    if destination.exists():
        if destination.read_bytes() != data:
            raise RuntimeError(f"refusing to overwrite different content: {destination}")
    else:
        destination.write_bytes(data)
    written.add(relative)
    return (Path("Extracted") / relative).as_posix()


def manifest_row() -> dict[str, object]:
    return {
        "source_file": "",
        "source_size": "",
        "entry_index": "",
        "status": "",
        "resource_type": "",
        "resource_type_id": "",
        "resource_name": "",
        "language_id": "",
        "resource_offset": "",
        "data_offset": "",
        "data_size": "",
        "payload_sha256": "",
        "payload_file": "",
        "friendly_file": "",
        "friendly_kind": "",
        "data_version": "",
        "memory_flags": "",
        "version": "",
        "characteristics": "",
        "error": "",
    }


MANIFEST_FIELDS = list(manifest_row())


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--clean",
        action="store_true",
        help="remove only the extractor's previous generated output before running",
    )
    args = parser.parse_args()

    if args.clean:
        clean_generated_output()
    OUTPUT.mkdir(parents=True, exist_ok=True)

    sources = source_files()
    rows: list[dict[str, object]] = []
    errors: list[str] = []
    empty_files: list[str] = []
    written: set[Path] = set()
    payload_hashes: dict[str, int] = {}
    friendly_counts = {"ICO": 0, "BMP": 0, "PNG": 0}
    friendly_hashes = {"ICO": set(), "BMP": set(), "PNG": set()}
    resource_entries = 0

    for source in sources:
        relative_source = source.relative_to(ROOT)
        source_name = relative_source.as_posix()
        source_size = source.stat().st_size

        if source_size == 0:
            empty_files.append(source_name)
            row = manifest_row()
            row.update(source_file=source_name, source_size=0, status="empty")
            rows.append(row)
            continue

        try:
            resources = parse_res(source)
        except Exception as exc:
            message = f"{source_name}: {exc}"
            errors.append(message)
            row = manifest_row()
            row.update(
                source_file=source_name,
                source_size=source_size,
                status="error",
                error=str(exc),
            )
            rows.append(row)
            continue

        if not resources:
            row = manifest_row()
            row.update(
                source_file=source_name,
                source_size=source_size,
                status="no_resources",
            )
            rows.append(row)

        # Group icons refer to RT_ICON entries by numeric resource ID.  Prefer
        # the group's language if multiple language variants are present.
        icon_candidates: dict[int, list[Resource]] = {}
        for resource in resources:
            if resource.type == 3 and isinstance(resource.name, int):
                icon_candidates.setdefault(resource.name, []).append(resource)

        for index, resource in enumerate(resources):
            resource_entries += 1
            digest = hashlib.sha256(resource.data).hexdigest()
            payload_hashes.setdefault(digest, len(resource.data))

            # PNG is already a directly usable file, so use that file as the
            # exact payload output rather than storing a duplicate .bin copy.
            if is_png(resource.data):
                payload_relative = Path("images") / f"{digest}.png"
            else:
                payload_relative = Path("payloads") / f"{digest}.bin"
            payload_file = store_file(payload_relative, resource.data, written)

            row = manifest_row()
            row.update(
                source_file=source_name,
                source_size=source_size,
                entry_index=index,
                status="ok",
                resource_type=resource_type_label(resource.type),
                resource_type_id=resource.type,
                resource_name=resource.name,
                language_id=resource.language,
                resource_offset=resource.offset,
                data_offset=resource.offset + resource.header_size,
                data_size=len(resource.data),
                payload_sha256=digest,
                payload_file=payload_file,
                data_version=resource.data_version,
                memory_flags=resource.memory_flags,
                version=resource.version,
                characteristics=resource.characteristics,
            )
            row_errors: list[str] = []

            if resource.type == 14:  # RT_GROUP_ICON
                icons: dict[int, bytes] = {}
                for icon_id, candidates in icon_candidates.items():
                    selected = next(
                        (
                            candidate
                            for candidate in candidates
                            if candidate.language == resource.language
                        ),
                        candidates[0],
                    )
                    icons[icon_id] = selected.data
                try:
                    ico_data, warnings = make_ico(resource.data, icons)
                    ico_digest = hashlib.sha256(ico_data).hexdigest()
                    ico_relative = Path("icons") / f"{ico_digest}.ico"
                    row["friendly_file"] = store_file(ico_relative, ico_data, written)
                    row["friendly_kind"] = "ICO"
                    if ico_digest not in friendly_hashes["ICO"]:
                        friendly_hashes["ICO"].add(ico_digest)
                        friendly_counts["ICO"] += 1
                    row_errors.extend(warnings)
                except Exception as exc:
                    row_errors.append(f"ICO conversion: {exc}")

            elif resource.type == 2:  # RT_BITMAP
                try:
                    bmp_data = dib_to_bmp(resource.data)
                    bmp_digest = hashlib.sha256(bmp_data).hexdigest()
                    bmp_relative = Path("bitmaps") / f"{bmp_digest}.bmp"
                    row["friendly_file"] = store_file(bmp_relative, bmp_data, written)
                    row["friendly_kind"] = "BMP"
                    if bmp_digest not in friendly_hashes["BMP"]:
                        friendly_hashes["BMP"].add(bmp_digest)
                        friendly_counts["BMP"] += 1
                except Exception as exc:
                    row_errors.append(f"BMP conversion: {exc}")

            if is_png(resource.data):
                # This is the same bytes as payload_file, not another copy.
                row["friendly_file"] = payload_file
                row["friendly_kind"] = "PNG"
                if digest not in friendly_hashes["PNG"]:
                    friendly_hashes["PNG"].add(digest)
                    friendly_counts["PNG"] += 1

            if row_errors:
                row["status"] = "warning"
                row["error"] = "; ".join(row_errors)
                errors.extend(f"{source_name} entry {index}: {error}" for error in row_errors)
            rows.append(row)

    manifest_path = OUTPUT / "manifest.csv"
    with manifest_path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=MANIFEST_FIELDS, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)

    # Count friendly files by their actual output category.  PNG files are
    # included in payload_hashes as well as in the PNG friendly category.
    summary = {
        "source_files": len(sources),
        "nonempty_source_files": len(sources) - len(empty_files),
        "empty_source_files": len(empty_files),
        "empty_files": empty_files,
        "resource_entries": resource_entries,
        "manifest_rows": len(rows),
        "unique_payloads": len(payload_hashes),
        "unique_payload_bytes": sum(payload_hashes.values()),
        "friendly_files": friendly_counts,
        "errors": errors,
    }
    summary_path = OUTPUT / "summary.json"
    summary_path.write_text(
        json.dumps(summary, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    readme = f"""# Extracted TenBlue resources

This directory was generated from every non-empty `.res` file in the repository.
The source files were not modified.

- Source `.res` files scanned: **{len(sources)}**
- Non-empty source files: **{len(sources) - len(empty_files)}**
- Empty placeholder files: **{len(empty_files)}**
- Resource entries recorded: **{resource_entries}**
- Distinct exact payloads: **{len(payload_hashes)}** ({sum(payload_hashes.values()):,} bytes)
- Distinct ICO conversions: **{friendly_counts['ICO']}**
- Distinct BMP conversions: **{friendly_counts['BMP']}**
- Distinct PNG payloads/exports: **{friendly_counts['PNG']}**

## Files

- `manifest.csv` has one row per resource entry, plus rows for empty or unreadable
  source files. It records the source path, resource type, name, language,
  offsets, SHA-256 digest, exact payload path, and any friendly conversion.
- `payloads/*.bin` contains exact, unmodified resource payload bytes. Identical
  payloads are stored once and referenced by multiple manifest rows.
- `images/*.png` contains exact PNG payloads. These are also the friendly PNG
  exports, so they are not duplicated in `payloads`.
- `icons/*.ico` contains usable ICO files reconstructed from RT_GROUP_ICON and
  its referenced RT_ICON payloads.
- `bitmaps/*.bmp` contains BMP files reconstructed from RT_BITMAP DIB payloads.
- `summary.json` contains machine-readable totals and any warnings/errors.

The content-addressed layout intentionally avoids writing thousands of duplicate
files. Use `manifest.csv` to find all occurrences of a payload or to trace it back
to its original source folder and resource name. Empty `.res` placeholders are
listed in the manifest and `summary.json`; they contain no resources to extract.

To regenerate the output, run from the repository root:

```sh
python3 tools/extract_all_resources.py --clean
```
"""
    (OUTPUT / "README.md").write_text(readme, encoding="utf-8")

    print(f"Scanned {len(sources)} RES files ({len(empty_files)} empty).")
    print(f"Recorded {resource_entries} resource entries in {manifest_path.relative_to(ROOT)}.")
    print(
        f"Stored {len(payload_hashes)} distinct exact payloads "
        f"({sum(payload_hashes.values()):,} bytes)."
    )
    print(
        "Friendly outputs: "
        + ", ".join(f"{count} {kind}" for kind, count in friendly_counts.items())
        + "."
    )
    if errors:
        print(f"Warnings/errors: {len(errors)}", file=sys.stderr)
        for error in errors[:20]:
            print(f"  {error}", file=sys.stderr)
        if len(errors) > 20:
            print(f"  ... {len(errors) - 20} more", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
