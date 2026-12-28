```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/idx.yaml
sed -i 's|owner: team-unassigned|owner: team-idx|g' /opt/idp/backstage/idx.yaml
cat /opt/idp/backstage/idx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/idx.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
