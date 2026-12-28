```bash
grep -n 'package legacy_se057' /opt/devsec/opa/kiosk.rego
sed -i 's|package legacy_se057|package kiosk.authz|g' /opt/devsec/opa/kiosk.rego
cat /opt/devsec/opa/kiosk.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/kiosk.rego` contained a drifted/misconfigured value (`package legacy_se057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
