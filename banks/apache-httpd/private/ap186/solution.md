```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-audit.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^audit\.corp\.internal$
RewriteRule ^/(.*)$ https://audit.corp.internal/$1 [R=301,L]
EOF
```
