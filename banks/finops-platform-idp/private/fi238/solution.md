```bash
grep -n 'cost_center_unassigned' /opt/idp/karpenter/img.yaml
sed -i 's|cost_center_unassigned|name: pool-img|g' /opt/idp/karpenter/img.yaml
cat /opt/idp/karpenter/img.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/img.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
