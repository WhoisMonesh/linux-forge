```bash
grep -n 'deprecated_policy_val' /opt/idp/keda/gw.yaml
sed -i 's|deprecated_policy_val|name: gw-scale|g' /opt/idp/keda/gw.yaml
cat /opt/idp/keda/gw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/gw.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
