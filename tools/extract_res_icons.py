#!/usr/bin/env python3
"""Extract RT_GROUP_ICON resources from Windows .res files into standalone ICOs."""

from __future__ import annotations

import csv
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "Extracted"


def align4(value: int) -> int:
    return (value + 3) & ~3


def read_identifier(data: bytes, pos: int):
    if pos + 2 > len(data):
        raise ValueError("truncated resource identifier")
    first = struct.unpack_from("<H", data, pos)[0]
    if first == 0xFFFF:
        if pos + 4 > len(data):
            raise ValueError("truncated ordinal identifier")
        return struct.unpack_from("<H", data, pos + 2)[0], pos + 4
    chars = []
    while True:
        if pos + 2 > len(data):
            raise ValueError("unterminated string identifier")
        ch = struct.unpack_from("<H", data, pos)[0]
        pos += 2
        if ch == 0:
            break
        chars.append(chr(ch))
    return "".join(chars), pos


def parse_res(path: Path):
    data = path.read_bytes()
    pos = 0
    entries = []

    while pos + 8 <= len(data):
        entry_start = pos
        data_size, header_size = struct.unpack_from("<II", data, pos)
        if header_size < 8 or entry_start + header_size > len(data):
            raise ValueError(f"invalid header size at offset 0x{pos:X}")

        p = pos + 8
        resource_type, p = read_identifier(data, p)
        resource_name, p = read_identifier(data, p)
        p = align4(p)

        if p + 16 > entry_start + header_size:
            raise ValueError(f"truncated fixed header at offset 0x{pos:X}")

        _, _, language_id, _, _ = struct.unpack_from("<IHHII", data, p)
        data_start = entry_start + header_size
        data_end = data_start + data_size
        if data_end > len(data):
            raise ValueError(f"resource data exceeds file at offset 0x{pos:X}")

        entries.append({
            "type": resource_type,
            "name": resource_name,
            "language": language_id,
            "data": data[data_start:data_end],
        })
        pos = align4(data_end)

    return entries


def make_ico(group_data: bytes, icon_resources: dict[int, bytes]) -> bytes:
    if len(group_data) < 6:
        raise ValueError("group icon header is truncated")

    reserved, icon_type, count = struct.unpack_from("<HHH", group_data, 0)
    if reserved != 0 or icon_type != 1 or count == 0:
        raise ValueError("not a valid icon group")
    if len(group_data) < 6 + count * 14:
        raise ValueError("group icon entries are truncated")

    output = bytearray(struct.pack("<HHH", 0, 1, count))
    images = []
    offset = 6 + count * 16

    for i in range(count):
        entry = group_data[6 + i * 14: 6 + (i + 1) * 14]
        width, height, colors, reserved_byte, planes, bits, size, icon_id = struct.unpack(
            "<BBBBHHIH", entry
        )
        image = icon_resources.get(icon_id)
        if image is None:
            raise ValueError(f"missing RT_ICON resource ID {icon_id}")
        if len(image) != size:
            # Keep the actual resource bytes; some resource producers report stale sizes.
            size = len(image)

        output.extend(struct.pack(
            "<BBBBHHII",
            width, height, colors, reserved_byte, planes, bits, size, offset
        ))
        images.append(image)
        offset += len(image)

    for image in images:
        output.extend(image)
    return bytes(output)


def main() -> int:
    OUTPUT.mkdir(parents=True, exist_ok=True)
    manifest = []
    scanned = 0
    extracted = 0
    errors = []

    sources = sorted(
        p for p in ROOT.rglob("*.res")
        if OUTPUT not in p.parents and ".git" not in p.parts
    )

    for source in sources:
        if source.stat().st_size == 0:
            continue
        scanned += 1
        try:
            entries = parse_res(source)
            icons = {
                int(e["name"]): e["data"]
                for e in entries
                if e["type"] == 3 and isinstance(e["name"], int)
            }
            groups = [
                e for e in entries
                if e["type"] == 14 and isinstance(e["name"], (int, str))
            ]

            relative = source.relative_to(ROOT)
            destination_dir = OUTPUT / relative.parent / source.stem
            for group in groups:
                try:
                    ico = make_ico(group["data"], icons)
                    group_name = str(group["name"])
                    safe_name = "".join(
                        c if c.isalnum() or c in "-_" else "_" for c in group_name
                    )
                    filename = f"Group_{safe_name}.ico"
                    destination_dir.mkdir(parents=True, exist_ok=True)
                    destination = destination_dir / filename
                    destination.write_bytes(ico)
                    manifest.append({
                        "source_file": relative.as_posix(),
                        "group_id": group_name,
                        "icon_count": struct.unpack_from("<H", group["data"], 4)[0],
                        "ico_file": destination.relative_to(ROOT).as_posix(),
                    })
                    extracted += 1
                except Exception as exc:
                    errors.append(f"{relative}: group {group['name']}: {exc}")
        except Exception as exc:
            errors.append(f"{source.relative_to(ROOT)}: {exc}")

    manifest_path = OUTPUT / "manifest.csv"
    with manifest_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(
            f, fieldnames=["source_file", "group_id", "icon_count", "ico_file"]
        )
        writer.writeheader()
        writer.writerows(manifest)

    print(f"Non-empty .res files scanned: {scanned}")
    print(f"Icon groups extracted: {extracted}")
    print(f"Manifest: {manifest_path.relative_to(ROOT)}")
    if errors:
        print(f"Warnings/errors: {len(errors)}")
        for error in errors:
            print(f"WARNING: {error}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
