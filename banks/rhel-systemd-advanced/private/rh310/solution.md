```bash
grep -n 'LEGACY_DRIFT_RH310' /etc/udev/rules.d/99-meta.rules
sed -i 's|LEGACY_DRIFT_RH310|ID_SERIAL}=="meta"|g' /etc/udev/rules.d/99-meta.rules
cat /etc/udev/rules.d/99-meta.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-meta.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH310`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
