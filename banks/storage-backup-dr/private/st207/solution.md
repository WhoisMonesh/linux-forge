```bash
grep -n 'LEGACY_DRIFT_ST207' /etc/samba/conf.d/ci.conf
sed -i 's|LEGACY_DRIFT_ST207|path = /srv/smb/ci|g' /etc/samba/conf.d/ci.conf
cat /etc/samba/conf.d/ci.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/ci.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
