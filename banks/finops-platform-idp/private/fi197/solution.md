```bash
grep -n 'cost_center_unassigned' /opt/idp/karpenter/bill.yaml
sed -i 's|cost_center_unassigned|name: pool-bill|g' /opt/idp/karpenter/bill.yaml
cat /opt/idp/karpenter/bill.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/bill.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
