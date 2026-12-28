```bash
grep -n 'LEGACY_DRIFT_SR293' /opt/sre/gameday/grpc.md
sed -i 's|LEGACY_DRIFT_SR293|Game Day: grpc|g' /opt/sre/gameday/grpc.md
cat /opt/sre/gameday/grpc.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/grpc.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
