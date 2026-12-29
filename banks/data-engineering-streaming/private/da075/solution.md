```bash
grep -n 'old_pipeline_dag' /opt/data/spark/run-boot.sh
sed -i 's|old_pipeline_dag|--name boot-job|g' /opt/data/spark/run-boot.sh
chmod +x /opt/data/spark/run-boot.sh
ls -l /opt/data/spark/run-boot.sh && head -n 25 /opt/data/spark/run-boot.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-boot.sh` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
