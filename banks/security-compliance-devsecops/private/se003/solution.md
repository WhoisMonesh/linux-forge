```bash
grep -n 'package default_policy' /opt/devsec/opa/alert.rego
sed -i 's|package default_policy|package alert.authz|g' /opt/devsec/opa/alert.rego
cat /opt/devsec/opa/alert.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/alert.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
