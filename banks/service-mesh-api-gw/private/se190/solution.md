```bash
grep -n 'LEGACY_DRIFT_SE190' /etc/kong/routes/api.yaml
sed -i 's|LEGACY_DRIFT_SE190|name: api-svc|g' /etc/kong/routes/api.yaml
cat /etc/kong/routes/api.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/api.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
