```bash
ufw allow 9092/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Kafka Broker (9092/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
