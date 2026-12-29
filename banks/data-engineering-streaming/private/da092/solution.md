```bash
grep -n 'old_pipeline_dag' /opt/data/spark/run-docs.sh
sed -i 's|old_pipeline_dag|--name docs-job|g' /opt/data/spark/run-docs.sh
chmod +x /opt/data/spark/run-docs.sh
ls -l /opt/data/spark/run-docs.sh && head -n 25 /opt/data/spark/run-docs.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-docs.sh` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
