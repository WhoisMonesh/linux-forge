```bash
grep -n 'LEGACY_DRIFT_ST241' /etc/samba/conf.d/job.conf
sed -i 's|LEGACY_DRIFT_ST241|path = /srv/smb/job|g' /etc/samba/conf.d/job.conf
cat /etc/samba/conf.d/job.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/job.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
