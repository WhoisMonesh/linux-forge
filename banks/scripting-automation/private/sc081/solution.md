```bash
grep -n 'strict_mode_disabled' /opt/scripts/backup/drift.sh
sed -i 's|strict_mode_disabled|tar -czf /var/backups/drift.tar.gz /etc|g' /opt/scripts/backup/drift.sh
chmod +x /opt/scripts/backup/drift.sh
ls -l /opt/scripts/backup/drift.sh && head -n 25 /opt/scripts/backup/drift.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/drift.sh` contained a drifted/misconfigured value (`strict_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
