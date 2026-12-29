```bash
grep -n 'package default_policy' /opt/devsec/opa/kiosk.rego
sed -i 's|package default_policy|package kiosk.authz|g' /opt/devsec/opa/kiosk.rego
cat /opt/devsec/opa/kiosk.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/kiosk.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
