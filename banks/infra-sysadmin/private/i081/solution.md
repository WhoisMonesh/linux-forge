```bash
ufw allow 2379/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow etcd Client (2379/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
