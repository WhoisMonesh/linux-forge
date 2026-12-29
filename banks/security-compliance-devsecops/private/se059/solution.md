```bash
grep -n 'package default_policy' /opt/devsec/opa/mail.rego
sed -i 's|package default_policy|package mail.authz|g' /opt/devsec/opa/mail.rego
cat /opt/devsec/opa/mail.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/mail.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
