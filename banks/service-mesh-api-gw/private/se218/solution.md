```bash
grep -n 'LEGACY_DRIFT_SE218' /etc/kong/routes/etl.yaml
sed -i 's|LEGACY_DRIFT_SE218|name: etl-svc|g' /etc/kong/routes/etl.yaml
cat /etc/kong/routes/etl.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/etl.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
