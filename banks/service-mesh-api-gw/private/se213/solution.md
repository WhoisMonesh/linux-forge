```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/data.yaml
sed -i 's|mtls_mode_disabled|name: data-svc|g' /etc/kong/routes/data.yaml
cat /etc/kong/routes/data.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/data.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
