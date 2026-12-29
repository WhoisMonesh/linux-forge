```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/grpc.yaml
sed -i 's|deprecated_policy_val|team: grpc|g' /opt/idp/finops/grpc.yaml
cat /opt/idp/finops/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/grpc.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
