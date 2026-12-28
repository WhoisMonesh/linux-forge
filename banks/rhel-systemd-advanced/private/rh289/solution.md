```bash
grep -n 'LEGACY_DRIFT_RH289' /etc/udev/rules.d/99-fw.rules
sed -i 's|LEGACY_DRIFT_RH289|ID_SERIAL}=="fw"|g' /etc/udev/rules.d/99-fw.rules
cat /etc/udev/rules.d/99-fw.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-fw.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH289`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
