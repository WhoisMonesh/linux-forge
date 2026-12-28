```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-graphql.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^graphql\.corp\.internal$
RewriteRule ^/(.*)$ https://graphql.corp.internal/$1 [R=301,L]
EOF
```
