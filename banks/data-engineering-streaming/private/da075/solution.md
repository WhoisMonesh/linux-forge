```bash
grep -n 'LEGACY_DRIFT_DA075' /opt/data/spark/run-boot.sh
sed -i 's|LEGACY_DRIFT_DA075|--name boot-job|g' /opt/data/spark/run-boot.sh
chmod +x /opt/data/spark/run-boot.sh
ls -l /opt/data/spark/run-boot.sh && head -n 25 /opt/data/spark/run-boot.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-boot.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
