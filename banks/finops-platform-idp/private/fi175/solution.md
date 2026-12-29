```bash
grep -n 'deprecated_policy_val' /opt/idp/keda/idx.yaml
sed -i 's|deprecated_policy_val|name: idx-scale|g' /opt/idp/keda/idx.yaml
cat /opt/idp/keda/idx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/idx.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
