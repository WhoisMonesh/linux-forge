```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-ingest.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^ingest\.corp\.internal$
RewriteRule ^/(.*)$ https://ingest.corp.internal/$1 [R=301,L]
EOF
```
