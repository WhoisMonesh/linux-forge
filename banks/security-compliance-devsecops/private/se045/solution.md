```bash
grep -n 'package legacy_se045' /opt/devsec/opa/grpc.rego
sed -i 's|package legacy_se045|package grpc.authz|g' /opt/devsec/opa/grpc.rego
cat /opt/devsec/opa/grpc.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/grpc.rego` contained a drifted/misconfigured value (`package legacy_se045`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
