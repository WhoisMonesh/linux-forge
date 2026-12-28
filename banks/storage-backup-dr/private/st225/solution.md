```bash
grep -n 'LEGACY_DRIFT_ST225' /etc/samba/conf.d/flow.conf
sed -i 's|LEGACY_DRIFT_ST225|path = /srv/smb/flow|g' /etc/samba/conf.d/flow.conf
cat /etc/samba/conf.d/flow.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/flow.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST225`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
