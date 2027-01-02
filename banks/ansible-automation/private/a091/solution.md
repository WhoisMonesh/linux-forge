```bash
grep -n 'legacy_pkg' /opt/ansible/handlers/reload_sshd.yml
sed -i 's|legacy_pkg|reload sshd|g' /opt/ansible/handlers/reload_sshd.yml
cat /opt/ansible/handlers/reload_sshd.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/reload_sshd.yml` contained a drifted/misconfigured value (`legacy_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
