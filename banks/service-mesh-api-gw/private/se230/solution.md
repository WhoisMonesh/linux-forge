```bash
grep -n 'LEGACY_DRIFT_SE230' /etc/kong/routes/gql.yaml
sed -i 's|LEGACY_DRIFT_SE230|name: gql-svc|g' /etc/kong/routes/gql.yaml
cat /etc/kong/routes/gql.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/gql.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE230`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
