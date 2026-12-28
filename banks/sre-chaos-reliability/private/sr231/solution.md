```bash
grep -n 'LEGACY_DRIFT_SR231' /opt/sre/runbooks/grpc.md
sed -i 's|LEGACY_DRIFT_SR231|Runbook: grpc|g' /opt/sre/runbooks/grpc.md
cat /opt/sre/runbooks/grpc.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/grpc.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
