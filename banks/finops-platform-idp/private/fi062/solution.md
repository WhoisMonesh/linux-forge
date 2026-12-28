```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/meta.yaml
sed -i 's|owner: team-unassigned|owner: team-meta|g' /opt/idp/backstage/meta.yaml
cat /opt/idp/backstage/meta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/meta.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
