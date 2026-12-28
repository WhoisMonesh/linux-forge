```bash
grep -n 'package legacy_se043' /opt/devsec/opa/git.rego
sed -i 's|package legacy_se043|package git.authz|g' /opt/devsec/opa/git.rego
cat /opt/devsec/opa/git.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/git.rego` contained a drifted/misconfigured value (`package legacy_se043`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
