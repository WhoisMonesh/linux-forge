```bash
grep -n 'cost_center_unassigned' /opt/idp/karpenter/docs.yaml
sed -i 's|cost_center_unassigned|name: pool-docs|g' /opt/idp/karpenter/docs.yaml
cat /opt/idp/karpenter/docs.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/docs.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
