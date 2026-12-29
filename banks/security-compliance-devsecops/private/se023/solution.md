```bash
grep -n 'package default_policy' /opt/devsec/opa/cms.rego
sed -i 's|package default_policy|package cms.authz|g' /opt/devsec/opa/cms.rego
cat /opt/devsec/opa/cms.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/cms.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
