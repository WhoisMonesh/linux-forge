```bash
grep -n 'LEGACY_DRIFT_ST259' /usr/local/bin/restic-bill.sh
sed -i 's|LEGACY_DRIFT_ST259|restic backup /srv/bill|g' /usr/local/bin/restic-bill.sh
chmod +x /usr/local/bin/restic-bill.sh
ls -l /usr/local/bin/restic-bill.sh && head -n 25 /usr/local/bin/restic-bill.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-bill.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST259`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
