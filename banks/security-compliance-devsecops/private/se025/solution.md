```bash
grep -n 'package default_policy' /opt/devsec/opa/crm.rego
sed -i 's|package default_policy|package crm.authz|g' /opt/devsec/opa/crm.rego
cat /opt/devsec/opa/crm.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/crm.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
