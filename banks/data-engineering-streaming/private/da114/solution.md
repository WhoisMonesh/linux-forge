```bash
grep -n 'LEGACY_DRIFT_DA114' /opt/data/spark/run-img.sh
sed -i 's|LEGACY_DRIFT_DA114|--name img-job|g' /opt/data/spark/run-img.sh
chmod +x /opt/data/spark/run-img.sh
ls -l /opt/data/spark/run-img.sh && head -n 25 /opt/data/spark/run-img.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-img.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA114`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
