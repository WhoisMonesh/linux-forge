```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-hr.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^hr\.corp\.internal$
RewriteRule ^/(.*)$ https://hr.corp.internal/$1 [R=301,L]
EOF
```
