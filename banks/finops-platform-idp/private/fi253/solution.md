```bash
grep -n 'LEGACY_DRIFT_FI253' /opt/idp/finops/app.yaml
sed -i 's|LEGACY_DRIFT_FI253|team: app|g' /opt/idp/finops/app.yaml
cat /opt/idp/finops/app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/app.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
