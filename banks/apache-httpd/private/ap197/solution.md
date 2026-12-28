```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-config.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^config\.corp\.internal$
RewriteRule ^/(.*)$ https://config.corp.internal/$1 [R=301,L]
EOF
```
