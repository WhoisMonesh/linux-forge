```bash
grep -n 'cn=old_entry' /etc/krb5.conf.d/alert.conf
sed -i 's|cn=old_entry|ALERT.INTERNAL|g' /etc/krb5.conf.d/alert.conf
cat /etc/krb5.conf.d/alert.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/alert.conf` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
