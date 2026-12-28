```bash
ufw allow 10250/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Kubelet Metrics (10250/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
