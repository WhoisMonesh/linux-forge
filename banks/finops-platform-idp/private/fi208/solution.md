```bash
grep -n 'cost_center_unassigned' /opt/idp/karpenter/cli.yaml
sed -i 's|cost_center_unassigned|name: pool-cli|g' /opt/idp/karpenter/cli.yaml
cat /opt/idp/karpenter/cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/cli.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
