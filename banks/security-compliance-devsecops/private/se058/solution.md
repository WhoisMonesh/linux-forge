```bash
grep -n 'package default_policy' /opt/devsec/opa/log.rego
sed -i 's|package default_policy|package log.authz|g' /opt/devsec/opa/log.rego
cat /opt/devsec/opa/log.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/log.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
