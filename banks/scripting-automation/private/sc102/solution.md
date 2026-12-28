```bash
grep -n 'LEGACY_DRIFT_SC102' /opt/scripts/backup/lattice.sh
sed -i 's|LEGACY_DRIFT_SC102|tar -czf /var/backups/lattice.tar.gz /etc|g' /opt/scripts/backup/lattice.sh
chmod +x /opt/scripts/backup/lattice.sh
ls -l /opt/scripts/backup/lattice.sh && head -n 25 /opt/scripts/backup/lattice.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/lattice.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
