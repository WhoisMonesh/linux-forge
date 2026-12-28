```bash
grep -n 'package legacy_se046' /opt/devsec/opa/gw.rego
sed -i 's|package legacy_se046|package gw.authz|g' /opt/devsec/opa/gw.rego
cat /opt/devsec/opa/gw.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/gw.rego` contained a drifted/misconfigured value (`package legacy_se046`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
