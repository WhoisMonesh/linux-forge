```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/bus.yaml
sed -i 's|mtls_mode_disabled|name: bus-svc|g' /etc/kong/routes/bus.yaml
cat /etc/kong/routes/bus.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/bus.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
