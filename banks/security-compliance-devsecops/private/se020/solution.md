```bash
grep -n 'package default_policy' /opt/devsec/opa/chat.rego
sed -i 's|package default_policy|package chat.authz|g' /opt/devsec/opa/chat.rego
cat /opt/devsec/opa/chat.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/chat.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
