```bash
grep -n 'LEGACY_DRIFT_ST230' /etc/samba/conf.d/gql.conf
sed -i 's|LEGACY_DRIFT_ST230|path = /srv/smb/gql|g' /etc/samba/conf.d/gql.conf
cat /etc/samba/conf.d/gql.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/gql.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST230`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
