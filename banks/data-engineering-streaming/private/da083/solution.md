```bash
grep -n 'old_pipeline_dag' /opt/data/spark/run-ci.sh
sed -i 's|old_pipeline_dag|--name ci-job|g' /opt/data/spark/run-ci.sh
chmod +x /opt/data/spark/run-ci.sh
ls -l /opt/data/spark/run-ci.sh && head -n 25 /opt/data/spark/run-ci.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-ci.sh` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
