```bash
grep -n 'LEGACY_DRIFT_SC081' /opt/scripts/backup/drift.sh
sed -i 's|LEGACY_DRIFT_SC081|tar -czf /var/backups/drift.tar.gz /etc|g' /opt/scripts/backup/drift.sh
chmod +x /opt/scripts/backup/drift.sh
ls -l /opt/scripts/backup/drift.sh && head -n 25 /opt/scripts/backup/drift.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/drift.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
