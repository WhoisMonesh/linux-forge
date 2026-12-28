```bash
grep -n 'LEGACY_DRIFT_ST234' /etc/samba/conf.d/hook.conf
sed -i 's|LEGACY_DRIFT_ST234|path = /srv/smb/hook|g' /etc/samba/conf.d/hook.conf
cat /etc/samba/conf.d/hook.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/hook.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
