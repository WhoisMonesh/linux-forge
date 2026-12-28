```bash
ufw allow 6443/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Kubernetes API (6443/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
