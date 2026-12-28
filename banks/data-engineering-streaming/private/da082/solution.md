```bash
grep -n 'LEGACY_DRIFT_DA082' /opt/data/spark/run-chat.sh
sed -i 's|LEGACY_DRIFT_DA082|--name chat-job|g' /opt/data/spark/run-chat.sh
chmod +x /opt/data/spark/run-chat.sh
ls -l /opt/data/spark/run-chat.sh && head -n 25 /opt/data/spark/run-chat.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-chat.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
