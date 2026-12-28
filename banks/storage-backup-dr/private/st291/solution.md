```bash
grep -n 'LEGACY_DRIFT_ST291' /usr/local/bin/restic-git.sh
sed -i 's|LEGACY_DRIFT_ST291|restic backup /srv/git|g' /usr/local/bin/restic-git.sh
chmod +x /usr/local/bin/restic-git.sh
ls -l /usr/local/bin/restic-git.sh && head -n 25 /usr/local/bin/restic-git.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-git.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
