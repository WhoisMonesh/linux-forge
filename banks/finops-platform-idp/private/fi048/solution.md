```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/hook.yaml
sed -i 's|owner: team-unassigned|owner: team-hook|g' /opt/idp/backstage/hook.yaml
cat /opt/idp/backstage/hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/hook.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
