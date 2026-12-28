```bash
grep -n 'LEGACY_DRIFT_ST261' /usr/local/bin/restic-boot.sh
sed -i 's|LEGACY_DRIFT_ST261|restic backup /srv/boot|g' /usr/local/bin/restic-boot.sh
chmod +x /usr/local/bin/restic-boot.sh
ls -l /usr/local/bin/restic-boot.sh && head -n 25 /usr/local/bin/restic-boot.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-boot.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST261`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
