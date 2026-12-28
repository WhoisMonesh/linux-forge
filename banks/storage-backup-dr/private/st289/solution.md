```bash
grep -n 'LEGACY_DRIFT_ST289' /usr/local/bin/restic-fw.sh
sed -i 's|LEGACY_DRIFT_ST289|restic backup /srv/fw|g' /usr/local/bin/restic-fw.sh
chmod +x /usr/local/bin/restic-fw.sh
ls -l /usr/local/bin/restic-fw.sh && head -n 25 /usr/local/bin/restic-fw.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-fw.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST289`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
