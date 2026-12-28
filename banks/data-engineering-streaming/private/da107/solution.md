```bash
grep -n 'LEGACY_DRIFT_DA107' /opt/data/spark/run-grpc.sh
sed -i 's|LEGACY_DRIFT_DA107|--name grpc-job|g' /opt/data/spark/run-grpc.sh
chmod +x /opt/data/spark/run-grpc.sh
ls -l /opt/data/spark/run-grpc.sh && head -n 25 /opt/data/spark/run-grpc.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-grpc.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA107`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
