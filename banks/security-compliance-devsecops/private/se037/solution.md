```bash
grep -n 'package legacy_se037' /opt/devsec/opa/fin.rego
sed -i 's|package legacy_se037|package fin.authz|g' /opt/devsec/opa/fin.rego
cat /opt/devsec/opa/fin.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/fin.rego` contained a drifted/misconfigured value (`package legacy_se037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
