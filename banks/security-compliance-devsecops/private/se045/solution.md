```bash
grep -n 'package default_policy' /opt/devsec/opa/grpc.rego
sed -i 's|package default_policy|package grpc.authz|g' /opt/devsec/opa/grpc.rego
cat /opt/devsec/opa/grpc.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/grpc.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
