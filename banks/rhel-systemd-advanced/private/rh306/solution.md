```bash
grep -n 'LEGACY_DRIFT_RH306' /etc/udev/rules.d/99-log.rules
sed -i 's|LEGACY_DRIFT_RH306|ID_SERIAL}=="log"|g' /etc/udev/rules.d/99-log.rules
cat /etc/udev/rules.d/99-log.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-log.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH306`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
