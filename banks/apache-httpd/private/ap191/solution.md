```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-cart.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^cart\.corp\.internal$
RewriteRule ^/(.*)$ https://cart.corp.internal/$1 [R=301,L]
EOF
```
