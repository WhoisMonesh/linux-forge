```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-feed.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^feed\.corp\.internal$
RewriteRule ^/(.*)$ https://feed.corp.internal/$1 [R=301,L]
EOF
```
