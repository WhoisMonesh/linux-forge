```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/kiosk.yaml
sed -i 's|mtls_mode_disabled|name: kiosk-svc|g' /etc/kong/routes/kiosk.yaml
cat /etc/kong/routes/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/kiosk.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
