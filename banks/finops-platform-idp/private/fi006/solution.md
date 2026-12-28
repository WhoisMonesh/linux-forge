```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/arch.yaml
sed -i 's|owner: team-unassigned|owner: team-arch|g' /opt/idp/backstage/arch.yaml
cat /opt/idp/backstage/arch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/arch.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
