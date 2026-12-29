```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/grpc.md
sed -i 's|deprecated_slo_val|Runbook: grpc|g' /opt/sre/runbooks/grpc.md
cat /opt/sre/runbooks/grpc.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/grpc.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
