```bash
grep -n 'package legacy_se059' /opt/devsec/opa/mail.rego
sed -i 's|package legacy_se059|package mail.authz|g' /opt/devsec/opa/mail.rego
cat /opt/devsec/opa/mail.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/mail.rego` contained a drifted/misconfigured value (`package legacy_se059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
