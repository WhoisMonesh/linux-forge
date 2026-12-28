```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-files.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^files\.corp\.internal$
RewriteRule ^/(.*)$ https://files.corp.internal/$1 [R=301,L]
EOF
```
