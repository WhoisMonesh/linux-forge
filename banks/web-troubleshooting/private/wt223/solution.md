```bash
grep -n 'SSLEngine off' /etc/apache2/sites-enabled/fixssl-email.conf
sed -i 's|SSLEngine off|SSLEngine on|g' /etc/apache2/sites-enabled/fixssl-email.conf
cat /etc/apache2/sites-enabled/fixssl-email.conf
```

**Root cause & fix:** Replacing `SSLEngine off` with `SSLEngine on` restores valid configuration (`SSLEngine on`) without duplicating keys or corrupting the file.
