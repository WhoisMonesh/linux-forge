```bash
grep -n 'LEGACY_DRIFT_ST229' /etc/samba/conf.d/git.conf
sed -i 's|LEGACY_DRIFT_ST229|path = /srv/smb/git|g' /etc/samba/conf.d/git.conf
cat /etc/samba/conf.d/git.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/git.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
