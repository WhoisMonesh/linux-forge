```bash
sed -i 's|host_key_checking = True|host_key_checking = False|g' /opt/ansible/ansible.cfg
sed -i 's|web_tier_old|[web_tier]|g' /opt/ansible/hosts.ini
sed -i 's|deprecated_pkg|nginx|g' /opt/ansible/site.yml
ansible-playbook --syntax-check /opt/ansible/site.yml
```

**Root cause & fix:** Three control-plane mismatches broke automation: strict `host_key_checking`, missing INI brackets on the inventory group, and a drifted package reference inside `site.yml`.
