```bash
grep -n 'LEGACY_DRIFT_RH292' /etc/udev/rules.d/99-gql.rules
sed -i 's|LEGACY_DRIFT_RH292|ID_SERIAL}=="gql"|g' /etc/udev/rules.d/99-gql.rules
cat /etc/udev/rules.d/99-gql.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-gql.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH292`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
