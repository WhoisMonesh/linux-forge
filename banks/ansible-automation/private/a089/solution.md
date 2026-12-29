```bash
grep -n 'deprecated_pkg' /opt/ansible/handlers/reload_nginx.yml
sed -i 's|deprecated_pkg|reload nginx|g' /opt/ansible/handlers/reload_nginx.yml
cat /opt/ansible/handlers/reload_nginx.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/reload_nginx.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
