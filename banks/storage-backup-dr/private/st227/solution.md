```bash
grep -n 'LEGACY_DRIFT_ST227' /etc/samba/conf.d/fw.conf
sed -i 's|LEGACY_DRIFT_ST227|path = /srv/smb/fw|g' /etc/samba/conf.d/fw.conf
cat /etc/samba/conf.d/fw.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/fw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST227`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
