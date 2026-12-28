```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/chat.yaml
sed -i 's|owner: team-unassigned|owner: team-chat|g' /opt/idp/backstage/chat.yaml
cat /opt/idp/backstage/chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/chat.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
