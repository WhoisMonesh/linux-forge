```bash
grep -n 'LEGACY_DRIFT_SE237' /etc/kong/routes/idx.yaml
sed -i 's|LEGACY_DRIFT_SE237|name: idx-svc|g' /etc/kong/routes/idx.yaml
cat /etc/kong/routes/idx.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/idx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE237`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
