```bash
grep -n 'LEGACY_DRIFT_RH285' /etc/udev/rules.d/99-fin.rules
sed -i 's|LEGACY_DRIFT_RH285|ID_SERIAL}=="fin"|g' /etc/udev/rules.d/99-fin.rules
cat /etc/udev/rules.d/99-fin.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-fin.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH285`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
