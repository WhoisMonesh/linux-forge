```bash
grep -n 'LEGACY_DRIFT_ST307' /usr/local/bin/restic-mail.sh
sed -i 's|LEGACY_DRIFT_ST307|restic backup /srv/mail|g' /usr/local/bin/restic-mail.sh
chmod +x /usr/local/bin/restic-mail.sh
ls -l /usr/local/bin/restic-mail.sh && head -n 25 /usr/local/bin/restic-mail.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-mail.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST307`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
