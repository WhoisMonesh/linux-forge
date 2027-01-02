```bash
grep -n 'cost_center_unassigned' /opt/idp/karpenter/key.yaml
sed -i 's|cost_center_unassigned|name: pool-key|g' /opt/idp/karpenter/key.yaml
cat /opt/idp/karpenter/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/key.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
