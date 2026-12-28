```bash
grep -n 'package legacy_se054' /opt/devsec/opa/inv.rego
sed -i 's|package legacy_se054|package inv.authz|g' /opt/devsec/opa/inv.rego
cat /opt/devsec/opa/inv.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/inv.rego` contained a drifted/misconfigured value (`package legacy_se054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
