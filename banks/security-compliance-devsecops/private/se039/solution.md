```bash
grep -n 'package default_policy' /opt/devsec/opa/flow.rego
sed -i 's|package default_policy|package flow.authz|g' /opt/devsec/opa/flow.rego
cat /opt/devsec/opa/flow.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/flow.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
