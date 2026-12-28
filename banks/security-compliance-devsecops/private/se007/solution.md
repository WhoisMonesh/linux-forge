```bash
grep -n 'package legacy_se007' /opt/devsec/opa/auth.rego
sed -i 's|package legacy_se007|package auth.authz|g' /opt/devsec/opa/auth.rego
cat /opt/devsec/opa/auth.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/auth.rego` contained a drifted/misconfigured value (`package legacy_se007`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
