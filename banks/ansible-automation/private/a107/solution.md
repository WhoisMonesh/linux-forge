```bash
grep -n 'LEGACY_DRIFT_A107' /opt/ansible/handlers/restart_elasticsearch.yml
sed -i 's|LEGACY_DRIFT_A107|restart elasticsearch|g' /opt/ansible/handlers/restart_elasticsearch.yml
cat /opt/ansible/handlers/restart_elasticsearch.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_elasticsearch.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A107`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
