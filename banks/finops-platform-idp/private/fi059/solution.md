```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/mail.yaml
sed -i 's|owner: team-unassigned|owner: team-mail|g' /opt/idp/backstage/mail.yaml
cat /opt/idp/backstage/mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/mail.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
