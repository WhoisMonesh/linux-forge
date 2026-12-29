```bash
grep -n 'package default_policy' /opt/devsec/opa/img.rego
sed -i 's|package default_policy|package img.authz|g' /opt/devsec/opa/img.rego
cat /opt/devsec/opa/img.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/img.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
