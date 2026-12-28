```bash
grep -n 'LEGACY_DRIFT_SR045' /opt/chaos/pod/grpc.yaml
sed -i 's|LEGACY_DRIFT_SR045|name: kill-grpc|g' /opt/chaos/pod/grpc.yaml
cat /opt/chaos/pod/grpc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/grpc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR045`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
