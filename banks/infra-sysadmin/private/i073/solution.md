```bash
ufw allow 9200/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Elasticsearch (9200/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
