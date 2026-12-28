```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-events.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^events\.corp\.internal$
RewriteRule ^/(.*)$ https://events.corp.internal/$1 [R=301,L]
EOF
```
