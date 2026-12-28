```bash
grep -n 'package legacy_se014' /opt/devsec/opa/bus.rego
sed -i 's|package legacy_se014|package bus.authz|g' /opt/devsec/opa/bus.rego
cat /opt/devsec/opa/bus.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/bus.rego` contained a drifted/misconfigured value (`package legacy_se014`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
