```bash
grep -n 'LEGACY_DRIFT_A077' /opt/ansible/group_vars/tls_certbot.yml
sed -i 's|LEGACY_DRIFT_A077|role_name: tls_certbot|g' /opt/ansible/group_vars/tls_certbot.yml
cat /opt/ansible/group_vars/tls_certbot.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/tls_certbot.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
