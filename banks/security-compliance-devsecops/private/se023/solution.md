```bash
grep -n 'package legacy_se023' /opt/devsec/opa/cms.rego
sed -i 's|package legacy_se023|package cms.authz|g' /opt/devsec/opa/cms.rego
cat /opt/devsec/opa/cms.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/cms.rego` contained a drifted/misconfigured value (`package legacy_se023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
