```bash
grep -n 'LEGACY_DRIFT_SE226' /etc/kong/routes/form.yaml
sed -i 's|LEGACY_DRIFT_SE226|name: form-svc|g' /etc/kong/routes/form.yaml
cat /etc/kong/routes/form.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/form.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE226`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
