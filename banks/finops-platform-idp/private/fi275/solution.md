```bash
grep -n 'LEGACY_DRIFT_FI275' /opt/idp/finops/data.yaml
sed -i 's|LEGACY_DRIFT_FI275|team: data|g' /opt/idp/finops/data.yaml
cat /opt/idp/finops/data.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/data.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
