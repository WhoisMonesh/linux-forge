```bash
grep -n 'cost_center_unassigned' /opt/idp/karpenter/ha.yaml
sed -i 's|cost_center_unassigned|name: pool-ha|g' /opt/idp/karpenter/ha.yaml
cat /opt/idp/karpenter/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/ha.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
