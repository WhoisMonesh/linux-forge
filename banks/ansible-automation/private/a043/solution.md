```bash
grep -n 'PermitRootLogin yes' /opt/ansible/playbooks/harden-ssh.yml
sed -i 's|PermitRootLogin yes|PermitRootLogin no|g' /opt/ansible/playbooks/harden-ssh.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/harden-ssh.yml
cat /opt/ansible/playbooks/harden-ssh.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/harden-ssh.yml` contained a drifted/misconfigured value (`PermitRootLogin yes`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
