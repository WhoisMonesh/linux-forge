```bash
grep -n 'LEGACY_DRIFT_ST223' /etc/samba/conf.d/fin.conf
sed -i 's|LEGACY_DRIFT_ST223|path = /srv/smb/fin|g' /etc/samba/conf.d/fin.conf
cat /etc/samba/conf.d/fin.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/fin.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
