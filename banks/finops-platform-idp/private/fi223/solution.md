```bash
grep -n 'cost_center_unassigned' /opt/idp/karpenter/fin.yaml
sed -i 's|cost_center_unassigned|name: pool-fin|g' /opt/idp/karpenter/fin.yaml
cat /opt/idp/karpenter/fin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/fin.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
