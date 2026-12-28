```bash
grep -n 'package legacy_se020' /opt/devsec/opa/chat.rego
sed -i 's|package legacy_se020|package chat.authz|g' /opt/devsec/opa/chat.rego
cat /opt/devsec/opa/chat.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/chat.rego` contained a drifted/misconfigured value (`package legacy_se020`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
