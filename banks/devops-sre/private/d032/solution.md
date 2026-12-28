```bash
mkdir -p /root/incidents
grep '198.51.100.77' /var/log/auth.log > /root/incidents/inc-ssh-ip2.log
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Isolate Secondary SSH Attacker IP`. Executing this command enforces the required configuration cleanly.
