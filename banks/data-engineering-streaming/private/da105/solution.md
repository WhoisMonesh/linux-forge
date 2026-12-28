```bash
grep -n 'LEGACY_DRIFT_DA105' /opt/data/spark/run-git.sh
sed -i 's|LEGACY_DRIFT_DA105|--name git-job|g' /opt/data/spark/run-git.sh
chmod +x /opt/data/spark/run-git.sh
ls -l /opt/data/spark/run-git.sh && head -n 25 /opt/data/spark/run-git.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-git.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
