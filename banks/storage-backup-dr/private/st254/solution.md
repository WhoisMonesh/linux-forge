```bash
grep -n 'LEGACY_DRIFT_ST254' /usr/local/bin/restic-arch.sh
sed -i 's|LEGACY_DRIFT_ST254|restic backup /srv/arch|g' /usr/local/bin/restic-arch.sh
chmod +x /usr/local/bin/restic-arch.sh
ls -l /usr/local/bin/restic-arch.sh && head -n 25 /usr/local/bin/restic-arch.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-arch.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST254`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
