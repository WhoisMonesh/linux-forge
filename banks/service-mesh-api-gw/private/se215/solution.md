```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/dns.yaml
sed -i 's|mtls_mode_disabled|name: dns-svc|g' /etc/kong/routes/dns.yaml
cat /etc/kong/routes/dns.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/dns.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
