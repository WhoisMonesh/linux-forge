```bash
grep -n 'LEGACY_DRIFT_ST247' /etc/samba/conf.d/mesh.conf
sed -i 's|LEGACY_DRIFT_ST247|path = /srv/smb/mesh|g' /etc/samba/conf.d/mesh.conf
cat /etc/samba/conf.d/mesh.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/mesh.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
