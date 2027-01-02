```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/mail.yaml
sed -i 's|mtls_mode_disabled|name: mail-svc|g' /etc/kong/routes/mail.yaml
cat /etc/kong/routes/mail.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/mail.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
