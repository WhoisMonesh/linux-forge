```bash
grep -n 'LEGACY_DRIFT_FI152' /opt/idp/keda/db.yaml
sed -i 's|LEGACY_DRIFT_FI152|name: db-scale|g' /opt/idp/keda/db.yaml
cat /opt/idp/keda/db.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/db.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
