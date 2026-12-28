```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/cron.yaml
sed -i 's|owner: team-unassigned|owner: team-cron|g' /opt/idp/backstage/cron.yaml
cat /opt/idp/backstage/cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/cron.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
