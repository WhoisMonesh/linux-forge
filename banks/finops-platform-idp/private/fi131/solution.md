```bash
grep -n 'deprecated_policy_val' /opt/idp/keda/auth.yaml
sed -i 's|deprecated_policy_val|name: auth-scale|g' /opt/idp/keda/auth.yaml
cat /opt/idp/keda/auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/auth.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
