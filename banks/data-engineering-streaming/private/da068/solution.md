```bash
grep -n 'LEGACY_DRIFT_DA068' /opt/data/spark/run-arch.sh
sed -i 's|LEGACY_DRIFT_DA068|--name arch-job|g' /opt/data/spark/run-arch.sh
chmod +x /opt/data/spark/run-arch.sh
ls -l /opt/data/spark/run-arch.sh && head -n 25 /opt/data/spark/run-arch.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-arch.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
