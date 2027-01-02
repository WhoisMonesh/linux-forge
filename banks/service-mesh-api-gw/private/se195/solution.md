```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/bak.yaml
sed -i 's|mtls_mode_disabled|name: bak-svc|g' /etc/kong/routes/bak.yaml
cat /etc/kong/routes/bak.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/bak.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
