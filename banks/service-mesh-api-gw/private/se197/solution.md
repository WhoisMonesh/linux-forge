```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/bill.yaml
sed -i 's|mtls_mode_disabled|name: bill-svc|g' /etc/kong/routes/bill.yaml
cat /etc/kong/routes/bill.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/bill.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
