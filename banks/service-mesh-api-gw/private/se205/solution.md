```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/cert.yaml
sed -i 's|mtls_mode_disabled|name: cert-svc|g' /etc/kong/routes/cert.yaml
cat /etc/kong/routes/cert.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/cert.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
