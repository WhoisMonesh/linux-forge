```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/auth.yaml
sed -i 's|owner: team-unassigned|owner: team-auth|g' /opt/idp/backstage/auth.yaml
cat /opt/idp/backstage/auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/auth.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
