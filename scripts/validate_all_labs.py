#!/usr/bin/env python3
"""Compatibility wrapper delegating to scripts/validate_banks.py."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import validate_banks  # noqa: E402

if __name__ == "__main__":
    raise SystemExit(validate_banks.main())
