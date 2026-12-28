```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/cli.yaml
sed -i 's|owner: team-unassigned|owner: team-cli|g' /opt/idp/backstage/cli.yaml
cat /opt/idp/backstage/cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/cli.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
