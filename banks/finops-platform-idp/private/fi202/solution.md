```bash
grep -n 'cost_center_unassigned' /opt/idp/karpenter/calc.yaml
sed -i 's|cost_center_unassigned|name: pool-calc|g' /opt/idp/karpenter/calc.yaml
cat /opt/idp/karpenter/calc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/calc.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
