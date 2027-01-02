```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/adm.yaml
sed -i 's|mtls_mode_disabled|name: adm-svc|g' /etc/kong/routes/adm.yaml
cat /etc/kong/routes/adm.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/adm.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
