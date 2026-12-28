```bash
grep -n 'LEGACY_DRIFT_RH299' /etc/udev/rules.d/99-idx.rules
sed -i 's|LEGACY_DRIFT_RH299|ID_SERIAL}=="idx"|g' /etc/udev/rules.d/99-idx.rules
cat /etc/udev/rules.d/99-idx.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-idx.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
