```bash
grep -n 'LEGACY_DRIFT_SE196' /etc/kong/routes/batch.yaml
sed -i 's|LEGACY_DRIFT_SE196|name: batch-svc|g' /etc/kong/routes/batch.yaml
cat /etc/kong/routes/batch.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/batch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
