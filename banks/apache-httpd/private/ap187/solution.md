```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-auth.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^auth\.corp\.internal$
RewriteRule ^/(.*)$ https://auth.corp.internal/$1 [R=301,L]
EOF
```
