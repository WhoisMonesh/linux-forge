```bash
grep -n 'LEGACY_DRIFT_A066' /opt/ansible/group_vars/elk_shipper.yml
sed -i 's|LEGACY_DRIFT_A066|role_name: elk_shipper|g' /opt/ansible/group_vars/elk_shipper.yml
cat /opt/ansible/group_vars/elk_shipper.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/group_vars/elk_shipper.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
