```bash
grep -n 'old_pipeline_dag' /opt/data/spark/run-fw.sh
sed -i 's|old_pipeline_dag|--name fw-job|g' /opt/data/spark/run-fw.sh
chmod +x /opt/data/spark/run-fw.sh
ls -l /opt/data/spark/run-fw.sh && head -n 25 /opt/data/spark/run-fw.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-fw.sh` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
