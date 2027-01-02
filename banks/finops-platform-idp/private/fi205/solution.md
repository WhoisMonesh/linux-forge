```bash
grep -n 'cost_center_unassigned' /opt/idp/karpenter/cert.yaml
sed -i 's|cost_center_unassigned|name: pool-cert|g' /opt/idp/karpenter/cert.yaml
cat /opt/idp/karpenter/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/cert.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
