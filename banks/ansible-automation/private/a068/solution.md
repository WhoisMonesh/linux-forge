```bash
grep -n 'LEGACY_DRIFT_A068' /opt/ansible/group_vars/grafana_dash.yml
sed -i 's|LEGACY_DRIFT_A068|role_name: grafana_dash|g' /opt/ansible/group_vars/grafana_dash.yml
cat /opt/ansible/group_vars/grafana_dash.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/grafana_dash.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
