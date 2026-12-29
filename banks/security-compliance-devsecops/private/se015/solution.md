```bash
grep -n 'package default_policy' /opt/devsec/opa/cache.rego
sed -i 's|package default_policy|package cache.authz|g' /opt/devsec/opa/cache.rego
cat /opt/devsec/opa/cache.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/cache.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
