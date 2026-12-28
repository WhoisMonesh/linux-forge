```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-members.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^members\.corp\.internal$
RewriteRule ^/(.*)$ https://members.corp.internal/$1 [R=301,L]
EOF
```
