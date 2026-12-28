```bash
grep -n 'package legacy_se018' /opt/devsec/opa/cdn.rego
sed -i 's|package legacy_se018|package cdn.authz|g' /opt/devsec/opa/cdn.rego
cat /opt/devsec/opa/cdn.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/cdn.rego` contained a drifted/misconfigured value (`package legacy_se018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
