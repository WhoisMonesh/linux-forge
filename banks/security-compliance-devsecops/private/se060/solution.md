```bash
grep -n 'package legacy_se060' /opt/devsec/opa/map.rego
sed -i 's|package legacy_se060|package map.authz|g' /opt/devsec/opa/map.rego
cat /opt/devsec/opa/map.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/map.rego` contained a drifted/misconfigured value (`package legacy_se060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
