```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/adm.yaml
sed -i 's|owner: team-unassigned|owner: team-adm|g' /opt/idp/backstage/adm.yaml
cat /opt/idp/backstage/adm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/adm.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
