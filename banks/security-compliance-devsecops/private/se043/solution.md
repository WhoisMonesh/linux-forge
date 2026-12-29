```bash
grep -n 'package default_policy' /opt/devsec/opa/git.rego
sed -i 's|package default_policy|package git.authz|g' /opt/devsec/opa/git.rego
cat /opt/devsec/opa/git.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/git.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
