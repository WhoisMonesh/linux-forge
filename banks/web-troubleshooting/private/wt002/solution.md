```bash
grep -n '19999' /etc/nginx/sites-enabled/fix502-admin.conf
sed -i 's|19999|8080|g' /etc/nginx/sites-enabled/fix502-admin.conf
cat /etc/nginx/sites-enabled/fix502-admin.conf
```

**Root cause & fix:** Replacing `19999` with `8080` restores valid configuration (`proxy_pass http://127.0.0.1:8080;`) without duplicating keys or corrupting the file.
