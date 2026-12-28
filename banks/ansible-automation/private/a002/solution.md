```bash
mkdir -p /opt/ansible/inventories/qa
cat <<'EOF' > /opt/ansible/inventories/qa/hosts.ini
[qa_web]
qa-web-01 ansible_host=10.10.1.10
qa-web-02 ansible_host=10.10.1.11

[qa_db]
qa-db-01 ansible_host=10.10.2.10
EOF
```
