```bash
grep -n 'LEGACY_DRIFT_ST208' /etc/samba/conf.d/cli.conf
sed -i 's|LEGACY_DRIFT_ST208|path = /srv/smb/cli|g' /etc/samba/conf.d/cli.conf
cat /etc/samba/conf.d/cli.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/cli.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST208`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
