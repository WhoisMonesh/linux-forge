```bash
grep -n 'deprecated_policy_val' /opt/idp/keda/cache.yaml
sed -i 's|deprecated_policy_val|name: cache-scale|g' /opt/idp/keda/cache.yaml
cat /opt/idp/keda/cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/cache.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
