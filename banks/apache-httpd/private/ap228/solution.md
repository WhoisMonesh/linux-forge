```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-legal.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^legal\.corp\.internal$
RewriteRule ^/(.*)$ https://legal.corp.internal/$1 [R=301,L]
EOF
```
