```bash
grep -n 'LEGACY_DRIFT_ST192' /etc/samba/conf.d/arch.conf
sed -i 's|LEGACY_DRIFT_ST192|path = /srv/smb/arch|g' /etc/samba/conf.d/arch.conf
cat /etc/samba/conf.d/arch.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/arch.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
