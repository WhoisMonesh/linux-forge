```bash
grep -n 'deprecated_policy_val' /opt/idp/keda/hook.yaml
sed -i 's|deprecated_policy_val|name: hook-scale|g' /opt/idp/keda/hook.yaml
cat /opt/idp/keda/hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/hook.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
