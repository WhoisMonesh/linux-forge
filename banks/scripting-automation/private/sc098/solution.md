```bash
grep -n 'LEGACY_DRIFT_SC098' /opt/scripts/backup/jet.sh
sed -i 's|LEGACY_DRIFT_SC098|tar -czf /var/backups/jet.tar.gz /etc|g' /opt/scripts/backup/jet.sh
chmod +x /opt/scripts/backup/jet.sh
ls -l /opt/scripts/backup/jet.sh && head -n 25 /opt/scripts/backup/jet.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/jet.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
