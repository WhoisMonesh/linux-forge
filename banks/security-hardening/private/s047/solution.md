```bash
ufw deny 10250/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure Public Kubelet (10250/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
