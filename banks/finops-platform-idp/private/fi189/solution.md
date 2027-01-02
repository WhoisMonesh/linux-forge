```bash
grep -n 'cost_center_unassigned' /opt/idp/karpenter/alert.yaml
sed -i 's|cost_center_unassigned|name: pool-alert|g' /opt/idp/karpenter/alert.yaml
cat /opt/idp/karpenter/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/alert.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
