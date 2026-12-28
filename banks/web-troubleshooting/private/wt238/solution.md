```bash
sed -i 's|SSLEngine off|SSLEngine on|g' /etc/apache2/sites-enabled/fixssl-helpdesk.conf
cat /etc/apache2/sites-enabled/fixssl-helpdesk.conf
```

**Why:** Replacing `SSLEngine off` with `SSLEngine on` restores valid configuration (`SSLEngine on`) without duplicating keys or corrupting the file.
