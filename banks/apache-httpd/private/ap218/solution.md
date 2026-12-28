```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-helpdesk.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^helpdesk\.corp\.internal$
RewriteRule ^/(.*)$ https://helpdesk.corp.internal/$1 [R=301,L]
EOF
```
