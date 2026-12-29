```bash
grep -n 'package default_policy' /opt/devsec/opa/cli.rego
sed -i 's|package default_policy|package cli.authz|g' /opt/devsec/opa/cli.rego
cat /opt/devsec/opa/cli.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/cli.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
