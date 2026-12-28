```bash
grep -n 'LEGACY_DRIFT_RH302' /etc/udev/rules.d/99-inv.rules
sed -i 's|LEGACY_DRIFT_RH302|ID_SERIAL}=="inv"|g' /etc/udev/rules.d/99-inv.rules
cat /etc/udev/rules.d/99-inv.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-inv.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH302`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
