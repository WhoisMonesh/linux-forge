```bash
grep -n 'LEGACY_DRIFT_FI280' /opt/idp/finops/etl.yaml
sed -i 's|LEGACY_DRIFT_FI280|team: etl|g' /opt/idp/finops/etl.yaml
cat /opt/idp/finops/etl.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/etl.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
