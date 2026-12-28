# Web Troubleshooting Checklist
1. Check syntax: `nginx -t` / `apachectl configtest` / `catalina.sh configtest`
2. Check upstream ports: `ss -tulpn`
3. Check logs: `/var/log/nginx/error.log`, `journalctl -u nginx`
