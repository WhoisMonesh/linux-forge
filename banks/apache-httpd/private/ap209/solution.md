```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-finance.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^finance\.corp\.internal$
RewriteRule ^/(.*)$ https://finance.corp.internal/$1 [R=301,L]
EOF
```
