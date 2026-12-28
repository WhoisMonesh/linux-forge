```bash
grep -n 'LEGACY_DRIFT_FI261' /opt/idp/finops/boot.yaml
sed -i 's|LEGACY_DRIFT_FI261|team: boot|g' /opt/idp/finops/boot.yaml
cat /opt/idp/finops/boot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/boot.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI261`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
