```bash
grep -n 'old_pipeline_dag' /opt/data/spark/run-exp.sh
sed -i 's|old_pipeline_dag|--name exp-job|g' /opt/data/spark/run-exp.sh
chmod +x /opt/data/spark/run-exp.sh
ls -l /opt/data/spark/run-exp.sh && head -n 25 /opt/data/spark/run-exp.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-exp.sh` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
