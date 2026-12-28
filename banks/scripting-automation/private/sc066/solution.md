```bash
grep -n 'LEGACY_DRIFT_SC066' /opt/scripts/backup/zeta.sh
sed -i 's|LEGACY_DRIFT_SC066|tar -czf /var/backups/zeta.tar.gz /etc|g' /opt/scripts/backup/zeta.sh
chmod +x /opt/scripts/backup/zeta.sh
ls -l /opt/scripts/backup/zeta.sh && head -n 25 /opt/scripts/backup/zeta.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/zeta.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
