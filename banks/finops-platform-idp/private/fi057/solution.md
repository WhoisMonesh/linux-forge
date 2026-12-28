```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/kiosk.yaml
sed -i 's|owner: team-unassigned|owner: team-kiosk|g' /opt/idp/backstage/kiosk.yaml
cat /opt/idp/backstage/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/kiosk.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
