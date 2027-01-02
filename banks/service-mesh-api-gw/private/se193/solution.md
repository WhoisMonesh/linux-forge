```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/auth.yaml
sed -i 's|mtls_mode_disabled|name: auth-svc|g' /etc/kong/routes/auth.yaml
cat /etc/kong/routes/auth.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/auth.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
