```bash
grep -n 'deprecated_policy_val' /opt/idp/karpenter/batch.yaml
sed -i 's|deprecated_policy_val|name: pool-batch|g' /opt/idp/karpenter/batch.yaml
cat /opt/idp/karpenter/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/batch.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
