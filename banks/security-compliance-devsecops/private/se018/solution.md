```bash
grep -n 'package default_policy' /opt/devsec/opa/cdn.rego
sed -i 's|package default_policy|package cdn.authz|g' /opt/devsec/opa/cdn.rego
cat /opt/devsec/opa/cdn.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/cdn.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
