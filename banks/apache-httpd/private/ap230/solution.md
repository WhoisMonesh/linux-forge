```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-loyalty.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^loyalty\.corp\.internal$
RewriteRule ^/(.*)$ https://loyalty.corp.internal/$1 [R=301,L]
EOF
```
