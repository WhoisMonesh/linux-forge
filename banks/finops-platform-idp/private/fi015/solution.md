```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/cache.yaml
sed -i 's|owner: team-unassigned|owner: team-cache|g' /opt/idp/backstage/cache.yaml
cat /opt/idp/backstage/cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/cache.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
