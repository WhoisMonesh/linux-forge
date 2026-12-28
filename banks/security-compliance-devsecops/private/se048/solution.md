```bash
grep -n 'package legacy_se048' /opt/devsec/opa/hook.rego
sed -i 's|package legacy_se048|package hook.authz|g' /opt/devsec/opa/hook.rego
cat /opt/devsec/opa/hook.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/hook.rego` contained a drifted/misconfigured value (`package legacy_se048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
