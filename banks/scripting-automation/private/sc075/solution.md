```bash
grep -n 'LEGACY_DRIFT_SC075' /opt/scripts/backup/cipher.sh
sed -i 's|LEGACY_DRIFT_SC075|tar -czf /var/backups/cipher.tar.gz /etc|g' /opt/scripts/backup/cipher.sh
chmod +x /opt/scripts/backup/cipher.sh
ls -l /opt/scripts/backup/cipher.sh && head -n 25 /opt/scripts/backup/cipher.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/cipher.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
