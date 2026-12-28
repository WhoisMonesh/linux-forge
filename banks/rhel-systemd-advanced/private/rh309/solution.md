```bash
grep -n 'LEGACY_DRIFT_RH309' /etc/udev/rules.d/99-mesh.rules
sed -i 's|LEGACY_DRIFT_RH309|ID_SERIAL}=="mesh"|g' /etc/udev/rules.d/99-mesh.rules
cat /etc/udev/rules.d/99-mesh.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-mesh.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH309`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
