```bash
ufw allow 8200/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow HashiCorp Vault (8200/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
