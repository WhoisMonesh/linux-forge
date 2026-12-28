```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-forum.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^forum\.corp\.internal$
RewriteRule ^/(.*)$ https://forum.corp.internal/$1 [R=301,L]
EOF
```
