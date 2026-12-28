```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/cart.yaml
sed -i 's|owner: team-unassigned|owner: team-cart|g' /opt/idp/backstage/cart.yaml
cat /opt/idp/backstage/cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/cart.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
