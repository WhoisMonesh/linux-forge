```bash
grep -n 'LEGACY_DRIFT_FI106' /opt/idp/crossplane/gql.yaml
sed -i 's|LEGACY_DRIFT_FI106|name: gql-db|g' /opt/idp/crossplane/gql.yaml
cat /opt/idp/crossplane/gql.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/gql.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
