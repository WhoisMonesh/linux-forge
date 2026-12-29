```bash
grep -n 'package default_policy' /opt/devsec/opa/gql.rego
sed -i 's|package default_policy|package gql.authz|g' /opt/devsec/opa/gql.rego
cat /opt/devsec/opa/gql.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/gql.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
