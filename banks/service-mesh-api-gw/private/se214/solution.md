```bash
grep -n 'LEGACY_DRIFT_SE214' /etc/kong/routes/db.yaml
sed -i 's|LEGACY_DRIFT_SE214|name: db-svc|g' /etc/kong/routes/db.yaml
cat /etc/kong/routes/db.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/db.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE214`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
