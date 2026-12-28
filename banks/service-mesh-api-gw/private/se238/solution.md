```bash
grep -n 'LEGACY_DRIFT_SE238' /etc/kong/routes/img.yaml
sed -i 's|LEGACY_DRIFT_SE238|name: img-svc|g' /etc/kong/routes/img.yaml
cat /etc/kong/routes/img.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/img.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
