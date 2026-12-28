```bash
grep -n 'LEGACY_DRIFT_A089' /opt/ansible/handlers/reload_nginx.yml
sed -i 's|LEGACY_DRIFT_A089|reload nginx|g' /opt/ansible/handlers/reload_nginx.yml
cat /opt/ansible/handlers/reload_nginx.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/reload_nginx.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
