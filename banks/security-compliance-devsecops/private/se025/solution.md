```bash
grep -n 'package legacy_se025' /opt/devsec/opa/crm.rego
sed -i 's|package legacy_se025|package crm.authz|g' /opt/devsec/opa/crm.rego
cat /opt/devsec/opa/crm.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/crm.rego` contained a drifted/misconfigured value (`package legacy_se025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
