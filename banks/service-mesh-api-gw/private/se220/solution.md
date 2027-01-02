```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/exp.yaml
sed -i 's|mtls_mode_disabled|name: exp-svc|g' /etc/kong/routes/exp.yaml
cat /etc/kong/routes/exp.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/exp.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
