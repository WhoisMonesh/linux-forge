```bash
grep -n 'LEGACY_DRIFT_FI297' /opt/idp/finops/hr.yaml
sed -i 's|LEGACY_DRIFT_FI297|team: hr|g' /opt/idp/finops/hr.yaml
cat /opt/idp/finops/hr.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/hr.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI297`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
