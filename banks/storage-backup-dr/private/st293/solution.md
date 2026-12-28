```bash
grep -n 'LEGACY_DRIFT_ST293' /usr/local/bin/restic-grpc.sh
sed -i 's|LEGACY_DRIFT_ST293|restic backup /srv/grpc|g' /usr/local/bin/restic-grpc.sh
chmod +x /usr/local/bin/restic-grpc.sh
ls -l /usr/local/bin/restic-grpc.sh && head -n 25 /usr/local/bin/restic-grpc.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-grpc.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
