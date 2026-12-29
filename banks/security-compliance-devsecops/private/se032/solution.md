```bash
grep -n 'package default_policy' /opt/devsec/opa/etl.rego
sed -i 's|package default_policy|package etl.authz|g' /opt/devsec/opa/etl.rego
cat /opt/devsec/opa/etl.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/etl.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
