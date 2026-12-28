```bash
grep -n 'LEGACY_DRIFT_T103' /opt/terraform/security/sg_grpc_50051.tf
sed -i 's|LEGACY_DRIFT_T103|from_port = 50051|g' /opt/terraform/security/sg_grpc_50051.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_grpc_50051.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_grpc_50051.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
