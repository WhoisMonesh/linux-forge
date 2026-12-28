```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-notify.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^notify\.corp\.internal$
RewriteRule ^/(.*)$ https://notify.corp.internal/$1 [R=301,L]
EOF
```
