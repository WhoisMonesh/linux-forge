```bash
grep -n 'LEGACY_DRIFT_SE248' /etc/kong/routes/meta.yaml
sed -i 's|LEGACY_DRIFT_SE248|name: meta-svc|g' /etc/kong/routes/meta.yaml
cat /etc/kong/routes/meta.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/meta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
