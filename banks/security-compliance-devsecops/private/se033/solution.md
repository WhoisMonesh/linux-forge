```bash
grep -n 'package default_policy' /opt/devsec/opa/evt.rego
sed -i 's|package default_policy|package evt.authz|g' /opt/devsec/opa/evt.rego
cat /opt/devsec/opa/evt.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/evt.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
