```bash
grep -n 'package default_policy' /opt/devsec/opa/bus.rego
sed -i 's|package default_policy|package bus.authz|g' /opt/devsec/opa/bus.rego
cat /opt/devsec/opa/bus.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/bus.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
