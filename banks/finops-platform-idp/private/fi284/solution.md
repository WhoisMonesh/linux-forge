```bash
grep -n 'LEGACY_DRIFT_FI284' /opt/idp/finops/file.yaml
sed -i 's|LEGACY_DRIFT_FI284|team: file|g' /opt/idp/finops/file.yaml
cat /opt/idp/finops/file.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/file.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
