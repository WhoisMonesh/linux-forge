```bash
grep -n 'cost_center_unassigned' /opt/idp/karpenter/cart.yaml
sed -i 's|cost_center_unassigned|name: pool-cart|g' /opt/idp/karpenter/cart.yaml
cat /opt/idp/karpenter/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/cart.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
