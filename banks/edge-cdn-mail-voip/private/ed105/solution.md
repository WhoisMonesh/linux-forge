```bash
grep -n 'LEGACY_DRIFT_ED105' /etc/dovecot/conf.d/90-git.conf
sed -i 's|LEGACY_DRIFT_ED105|namespace git|g' /etc/dovecot/conf.d/90-git.conf
cat /etc/dovecot/conf.d/90-git.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-git.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
