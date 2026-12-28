```bash
ufw allow 2380/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow etcd Peer (2380/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
