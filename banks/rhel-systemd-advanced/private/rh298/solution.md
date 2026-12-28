```bash
grep -n 'LEGACY_DRIFT_RH298' /etc/udev/rules.d/99-iam.rules
sed -i 's|LEGACY_DRIFT_RH298|ID_SERIAL}=="iam"|g' /etc/udev/rules.d/99-iam.rules
cat /etc/udev/rules.d/99-iam.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-iam.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH298`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
