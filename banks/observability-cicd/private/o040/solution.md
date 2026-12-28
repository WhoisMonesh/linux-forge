```bash
grep -n 'LEGACY_DRIFT_O040' /opt/logging/grpc-access.yml
sed -i 's|LEGACY_DRIFT_O040|name: grpc-access|g' /opt/logging/grpc-access.yml
cat /opt/logging/grpc-access.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/grpc-access.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
