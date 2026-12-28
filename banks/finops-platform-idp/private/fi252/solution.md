```bash
grep -n 'LEGACY_DRIFT_FI252' /opt/idp/finops/api.yaml
sed -i 's|LEGACY_DRIFT_FI252|team: api|g' /opt/idp/finops/api.yaml
cat /opt/idp/finops/api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/api.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
