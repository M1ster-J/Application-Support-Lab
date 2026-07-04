#!/usr/bin/env python3
"""Parse the sample logs and print useful support findings."""

from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
EVIDENCE = ROOT / "evidence"


def fields_from_line(line: str) -> dict[str, str]:
    fields = {}
    for part in line.split():
        if "=" in part:
            key, value = part.split("=", 1)
            fields[key] = value
    return fields


def print_access_denied() -> None:
    print("Access denied findings:")
    for line in (EVIDENCE / "auth.log").read_text(encoding="utf-8").splitlines():
        if "access_denied" not in line:
            continue
        fields = fields_from_line(line)
        print(
            f"- username={fields.get('username')} "
            f"app={fields.get('app')} "
            f"reason={fields.get('reason')} "
            f"required_group={fields.get('required_group')}"
        )


def print_timeouts() -> None:
    print("\nTimeout findings:")
    for line in (EVIDENCE / "app.log").read_text(encoding="utf-8").splitlines():
        if "request_timeout" not in line:
            continue
        fields = fields_from_line(line)
        print(
            f"- request_id={fields.get('request_id')} "
            f"path={fields.get('path')} "
            f"duration_ms={fields.get('duration_ms')} "
            f"downstream={fields.get('downstream')}"
        )


def main() -> None:
    print_access_denied()
    print_timeouts()


if __name__ == "__main__":
    main()
