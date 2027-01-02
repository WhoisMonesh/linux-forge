```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/grpc.yaml
sed -i 's|cost_center_unassigned|team: grpc|g' /opt/idp/finops/grpc.yaml
cat /opt/idp/finops/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/grpc.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
