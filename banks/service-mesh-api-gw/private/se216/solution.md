```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/docs.yaml
sed -i 's|mtls_mode_disabled|name: docs-svc|g' /etc/kong/routes/docs.yaml
cat /etc/kong/routes/docs.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/docs.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
