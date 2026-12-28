```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-accounts.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^accounts\.corp\.internal$
RewriteRule ^/(.*)$ https://accounts.corp.internal/$1 [R=301,L]
EOF
```
