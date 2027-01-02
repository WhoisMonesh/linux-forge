```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/map.yaml
sed -i 's|mtls_mode_disabled|name: map-svc|g' /etc/kong/routes/map.yaml
cat /etc/kong/routes/map.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/map.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
