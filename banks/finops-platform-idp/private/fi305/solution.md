```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/kiosk.yaml
sed -i 's|cost_center_unassigned|team: kiosk|g' /opt/idp/finops/kiosk.yaml
cat /opt/idp/finops/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/kiosk.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
