```bash
grep -n 'LEGACY_DRIFT_DA121' /opt/data/spark/run-mail.sh
sed -i 's|LEGACY_DRIFT_DA121|--name mail-job|g' /opt/data/spark/run-mail.sh
chmod +x /opt/data/spark/run-mail.sh
ls -l /opt/data/spark/run-mail.sh && head -n 25 /opt/data/spark/run-mail.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-mail.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA121`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
