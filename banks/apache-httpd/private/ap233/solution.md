```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-media.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^media\.corp\.internal$
RewriteRule ^/(.*)$ https://media.corp.internal/$1 [R=301,L]
EOF
```
