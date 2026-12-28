```bash
grep -n 'LEGACY_DRIFT_A067' /opt/ansible/group_vars/prom_scrape.yml
sed -i 's|LEGACY_DRIFT_A067|role_name: prom_scrape|g' /opt/ansible/group_vars/prom_scrape.yml
cat /opt/ansible/group_vars/prom_scrape.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/prom_scrape.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
