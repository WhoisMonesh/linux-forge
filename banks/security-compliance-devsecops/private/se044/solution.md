```bash
grep -n 'package legacy_se044' /opt/devsec/opa/gql.rego
sed -i 's|package legacy_se044|package gql.authz|g' /opt/devsec/opa/gql.rego
cat /opt/devsec/opa/gql.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/gql.rego` contained a drifted/misconfigured value (`package legacy_se044`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
