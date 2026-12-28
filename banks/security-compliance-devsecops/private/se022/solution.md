```bash
grep -n 'package legacy_se022' /opt/devsec/opa/cli.rego
sed -i 's|package legacy_se022|package cli.authz|g' /opt/devsec/opa/cli.rego
cat /opt/devsec/opa/cli.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/cli.rego` contained a drifted/misconfigured value (`package legacy_se022`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
