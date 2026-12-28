```bash
grep -n 'package legacy_se021' /opt/devsec/opa/ci.rego
sed -i 's|package legacy_se021|package ci.authz|g' /opt/devsec/opa/ci.rego
cat /opt/devsec/opa/ci.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/ci.rego` contained a drifted/misconfigured value (`package legacy_se021`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
