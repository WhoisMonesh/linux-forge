```bash
grep -n 'deprecated_policy_val' /opt/idp/karpenter/boot.yaml
sed -i 's|deprecated_policy_val|name: pool-boot|g' /opt/idp/karpenter/boot.yaml
cat /opt/idp/karpenter/boot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/boot.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
