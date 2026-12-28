```bash
grep -n 'LEGACY_DRIFT_SE193' /etc/kong/routes/auth.yaml
sed -i 's|LEGACY_DRIFT_SE193|name: auth-svc|g' /etc/kong/routes/auth.yaml
cat /etc/kong/routes/auth.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/auth.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
