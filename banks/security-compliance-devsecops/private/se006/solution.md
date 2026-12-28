```bash
grep -n 'package legacy_se006' /opt/devsec/opa/arch.rego
sed -i 's|package legacy_se006|package arch.authz|g' /opt/devsec/opa/arch.rego
cat /opt/devsec/opa/arch.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/arch.rego` contained a drifted/misconfigured value (`package legacy_se006`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
