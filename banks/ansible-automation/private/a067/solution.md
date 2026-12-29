```bash
grep -n 'deprecated_pkg' /opt/ansible/group_vars/prom_scrape.yml
sed -i 's|deprecated_pkg|role_name: prom_scrape|g' /opt/ansible/group_vars/prom_scrape.yml
cat /opt/ansible/group_vars/prom_scrape.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/prom_scrape.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
