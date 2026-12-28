```bash
grep -n 'package legacy_se015' /opt/devsec/opa/cache.rego
sed -i 's|package legacy_se015|package cache.authz|g' /opt/devsec/opa/cache.rego
cat /opt/devsec/opa/cache.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/cache.rego` contained a drifted/misconfigured value (`package legacy_se015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
