```bash
grep -n 'LEGACY_DRIFT_A065' /opt/ansible/group_vars/kafka_broker.yml
sed -i 's|LEGACY_DRIFT_A065|role_name: kafka_broker|g' /opt/ansible/group_vars/kafka_broker.yml
cat /opt/ansible/group_vars/kafka_broker.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/kafka_broker.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
