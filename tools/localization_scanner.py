#!/usr/bin/env python3
"""Read-only scanner for possible user-facing strings in a Flutter project.

Run from the project root:
    python tools/localization_scanner.py

Optional:
    python tools/localization_scanner.py --root lib --out localization_scan
"""
import argparse
import csv
import json
import re
from pathlib import Path

# Finds ordinary single- and double-quoted Dart strings.
# Triple-quoted strings are intentionally left for manual review.
STRING_RE = re.compile(r"""(?P<raw>r)?(?P<q>['"])(?P<value>(?:\\.|(?! (?P=q)).)*?)(?P=q)""", re.VERBOSE | re.DOTALL)
UI_CONTEXT_RE = re.compile(
    r"\b(Text|SelectableText|TextSpan|Tooltip|SnackBar|AlertDialog|"
    r"showDialog|showModalBottomSheet|InputDecoration|labelText|hintText|"
    r"helperText|errorText|semanticsLabel|title|subtitle|message|content|validator)\b"
)
TECHNICAL_RE = re.compile(
    r"^(https?://|mailto:|tel:|assets?/|package:|lib/|"
    r".+\.(dart|png|jpg|jpeg|svg|json|db|mp4|pdf)$|"
    r"#[0-9A-Fa-f]{3,8}$|[A-Z0-9_]+$)"
)
WORD_RE = re.compile(r"[A-Za-zÀ-ÿ]{2,}", re.UNICODE)


def mask_comments(source):
    """Mask comments but preserve newlines and source positions."""
    pattern = re.compile(r"//[^\n]*|/\*.*?\*/", re.DOTALL)
    return pattern.sub(lambda m: re.sub(r"[^\n]", " ", m.group(0)), source)


def preview(value):
    return (
        value.replace(r"\n", " ")
        .replace(r"\t", " ")
        .replace(r"\'", "'")
        .replace(r'\"', '"')
        .strip()
    )


def classify(value, before, after):
    text = preview(value)
    if not text:
        return None, "empty"
    if "$" in text:
        return "review_dynamic", "contains possible Dart interpolation"
    if TECHNICAL_RE.match(text):
        return None, "technical string"
    if not WORD_RE.search(text):
        return None, "no natural-language words"

    context = before[-220:] + " " + after[:120]
    if UI_CONTEXT_RE.search(context):
        return "likely_ui", "near a common UI widget/property"
    return "review_context", "natural-language string; inspect its usage"


def scan_file(path, root):
    source = path.read_text(encoding="utf-8-sig", errors="replace")
    masked = mask_comments(source)
    rows = []

    for match in STRING_RE.finditer(masked):
        value = match.group("value")
        start, end = match.span()
        status, reason = classify(
            value,
            masked[max(0, start - 220):start],
            masked[end:min(len(masked), end + 120)],
        )
        if status is None:
            continue

        line = masked.count("\n", 0, start) + 1
        line_start = masked.rfind("\n", 0, start) + 1
        line_end = masked.find("\n", end)
        if line_end < 0:
            line_end = len(masked)

        rows.append({
            "file": str(path.relative_to(root.parent)),
            "line": line,
            "status": status,
            "text": preview(value),
            "reason": reason,
            "code_context": masked[line_start:line_end].strip()[:300],
        })
    return rows


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", default="lib")
    parser.add_argument("--out", default="localization_scan")
    args = parser.parse_args()

    root = Path(args.root).resolve()
    output = Path(args.out).resolve()
    if not root.is_dir():
        raise SystemExit(f"Folder not found: {root}")

    dart_files = sorted(root.rglob("*.dart"))
    results = []
    for path in dart_files:
        if path.name.startswith("app_localizations"):
            continue
        results.extend(scan_file(path, root))

    output.mkdir(parents=True, exist_ok=True)
    columns = ["file", "line", "status", "text", "reason", "code_context"]

    with (output / "localization_candidates.csv").open(
        "w", newline="", encoding="utf-8-sig"
    ) as file:
        writer = csv.DictWriter(file, fieldnames=columns)
        writer.writeheader()
        writer.writerows(results)

    (output / "localization_candidates.json").write_text(
        json.dumps(results, ensure_ascii=False, indent=2),
        encoding="utf-8",
    )

    counts = {
        key: sum(item["status"] == key for item in results)
        for key in ("likely_ui", "review_context", "review_dynamic")
    }
    summary = [
        "ConnectED IoT - Localization Scan",
        "=================================",
        f"Dart files scanned: {len(dart_files)}",
        f"Candidate strings: {len(results)}",
        f"Likely UI: {counts['likely_ui']}",
        f"Needs context review: {counts['review_context']}",
        f"Dynamic/interpolated: {counts['review_dynamic']}",
        "",
        "READ-ONLY: no Dart or ARB source files were modified.",
        "This report contains candidates, not guaranteed UI strings.",
        "Review results before creating translations or changing code.",
    ]
    (output / "localization_summary.txt").write_text(
        "\n".join(summary), encoding="utf-8"
    )
    print("\n".join(summary))
    print(f"\nReports saved in: {output}")


if __name__ == "__main__":
    main()
