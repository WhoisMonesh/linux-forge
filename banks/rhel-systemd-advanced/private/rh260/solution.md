```bash
grep -n 'LEGACY_DRIFT_RH260' /etc/udev/rules.d/99-blob.rules
sed -i 's|LEGACY_DRIFT_RH260|ID_SERIAL}=="blob"|g' /etc/udev/rules.d/99-blob.rules
cat /etc/udev/rules.d/99-blob.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-blob.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH260`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
