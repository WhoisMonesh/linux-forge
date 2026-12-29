```bash
grep -n 'cn=old_entry' /etc/krb5.conf.d/gw.conf
sed -i 's|cn=old_entry|GW.INTERNAL|g' /etc/krb5.conf.d/gw.conf
cat /etc/krb5.conf.d/gw.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/gw.conf` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
