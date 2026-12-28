```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-identity.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^identity\.corp\.internal$
RewriteRule ^/(.*)$ https://identity.corp.internal/$1 [R=301,L]
EOF
```
