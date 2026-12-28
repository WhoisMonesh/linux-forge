```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-oauth.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^oauth\.corp\.internal$
RewriteRule ^/(.*)$ https://oauth.corp.internal/$1 [R=301,L]
EOF
```
