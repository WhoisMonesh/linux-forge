```bash
grep -n 'LEGACY_DRIFT_ST255' /usr/local/bin/restic-auth.sh
sed -i 's|LEGACY_DRIFT_ST255|restic backup /srv/auth|g' /usr/local/bin/restic-auth.sh
chmod +x /usr/local/bin/restic-auth.sh
ls -l /usr/local/bin/restic-auth.sh && head -n 25 /usr/local/bin/restic-auth.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-auth.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST255`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
