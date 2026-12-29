```bash
grep -n 'deprecated_policy_val' /opt/idp/keda/meta.yaml
sed -i 's|deprecated_policy_val|name: meta-scale|g' /opt/idp/keda/meta.yaml
cat /opt/idp/keda/meta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/meta.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
