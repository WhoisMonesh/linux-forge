```bash
grep -n 'LEGACY_DRIFT_ST268' /usr/local/bin/restic-chat.sh
sed -i 's|LEGACY_DRIFT_ST268|restic backup /srv/chat|g' /usr/local/bin/restic-chat.sh
chmod +x /usr/local/bin/restic-chat.sh
ls -l /usr/local/bin/restic-chat.sh && head -n 25 /usr/local/bin/restic-chat.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-chat.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST268`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
