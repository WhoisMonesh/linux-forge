```bash
grep -n 'deprecated_policy_val' /opt/idp/karpenter/flow.yaml
sed -i 's|deprecated_policy_val|name: pool-flow|g' /opt/idp/karpenter/flow.yaml
cat /opt/idp/karpenter/flow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/flow.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
