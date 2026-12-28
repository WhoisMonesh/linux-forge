```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-mail.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^mail\.corp\.internal$
RewriteRule ^/(.*)$ https://mail.corp.internal/$1 [R=301,L]
EOF
```
