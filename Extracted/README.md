# Extracted TenBlue resources

This directory was generated from every non-empty `.res` file in the repository.
The source files were not modified.

- Source `.res` files scanned: **369**
- Non-empty source files: **349**
- Empty placeholder files: **20**
- Resource entries recorded: **22360**
- Distinct exact payloads: **6369** (37,856,609 bytes)
- Distinct ICO conversions: **711**
- Distinct BMP conversions: **184**
- Distinct PNG payloads/exports: **588**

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
