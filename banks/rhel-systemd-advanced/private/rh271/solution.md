```bash
grep -n 'LEGACY_DRIFT_RH271' /etc/udev/rules.d/99-cms.rules
sed -i 's|LEGACY_DRIFT_RH271|ID_SERIAL}=="cms"|g' /etc/udev/rules.d/99-cms.rules
cat /etc/udev/rules.d/99-cms.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-cms.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH271`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
