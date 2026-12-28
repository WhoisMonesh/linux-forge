```bash
grep -n 'owner: team-unassigned' /opt/idp/backstage/grpc.yaml
sed -i 's|owner: team-unassigned|owner: team-grpc|g' /opt/idp/backstage/grpc.yaml
cat /opt/idp/backstage/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/backstage/grpc.yaml` contained a drifted/misconfigured value (`owner: team-unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
