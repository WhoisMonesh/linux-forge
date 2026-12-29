```bash
grep -n 'old_pipeline_dag' /opt/data/spark/run-auth.sh
sed -i 's|old_pipeline_dag|--name auth-job|g' /opt/data/spark/run-auth.sh
chmod +x /opt/data/spark/run-auth.sh
ls -l /opt/data/spark/run-auth.sh && head -n 25 /opt/data/spark/run-auth.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-auth.sh` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
