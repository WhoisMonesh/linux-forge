```bash
grep -n 'LEGACY_DRIFT_RH263' /etc/udev/rules.d/99-cache.rules
sed -i 's|LEGACY_DRIFT_RH263|ID_SERIAL}=="cache"|g' /etc/udev/rules.d/99-cache.rules
cat /etc/udev/rules.d/99-cache.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-cache.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH263`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
