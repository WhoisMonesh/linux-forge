```bash
grep -n 'deprecated_policy_val' /opt/idp/karpenter/docs.yaml
sed -i 's|deprecated_policy_val|name: pool-docs|g' /opt/idp/karpenter/docs.yaml
cat /opt/idp/karpenter/docs.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/docs.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
