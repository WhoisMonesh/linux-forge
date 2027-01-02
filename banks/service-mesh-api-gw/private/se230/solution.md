```bash
grep -n 'mtls_mode_disabled' /etc/kong/routes/gql.yaml
sed -i 's|mtls_mode_disabled|name: gql-svc|g' /etc/kong/routes/gql.yaml
cat /etc/kong/routes/gql.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/gql.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
