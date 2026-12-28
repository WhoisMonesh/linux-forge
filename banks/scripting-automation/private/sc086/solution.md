```bash
grep -n 'LEGACY_DRIFT_SC086' /opt/scripts/backup/fiber.sh
sed -i 's|LEGACY_DRIFT_SC086|tar -czf /var/backups/fiber.tar.gz /etc|g' /opt/scripts/backup/fiber.sh
chmod +x /opt/scripts/backup/fiber.sh
ls -l /opt/scripts/backup/fiber.sh && head -n 25 /opt/scripts/backup/fiber.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/fiber.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
