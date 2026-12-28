```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/cert.yaml
sed -i 's|owner: team-unassigned|owner: team-cert|g' /opt/idp/backstage/cert.yaml
cat /opt/idp/backstage/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/cert.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
