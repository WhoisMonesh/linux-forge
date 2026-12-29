```bash
grep -n 'package default_policy' /opt/devsec/opa/fin.rego
sed -i 's|package default_policy|package fin.authz|g' /opt/devsec/opa/fin.rego
cat /opt/devsec/opa/fin.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/fin.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
