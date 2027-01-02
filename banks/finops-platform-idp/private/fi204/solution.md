```bash
grep -n 'cost_center_unassigned' /opt/idp/karpenter/cdn.yaml
sed -i 's|cost_center_unassigned|name: pool-cdn|g' /opt/idp/karpenter/cdn.yaml
cat /opt/idp/karpenter/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/cdn.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
