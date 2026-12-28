```bash
grep -n 'LEGACY_DRIFT_FI090' /opt/idp/crossplane/db.yaml
sed -i 's|LEGACY_DRIFT_FI090|name: db-db|g' /opt/idp/crossplane/db.yaml
cat /opt/idp/crossplane/db.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/db.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
