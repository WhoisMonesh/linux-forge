```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/img.yaml
sed -i 's|owner: team-unassigned|owner: team-img|g' /opt/idp/backstage/img.yaml
cat /opt/idp/backstage/img.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/img.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
