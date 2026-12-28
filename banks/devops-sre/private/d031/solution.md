```bash
mkdir -p /root/incidents
grep '203.0.113.45' /var/log/auth.log > /root/incidents/inc-ssh-ip1.log
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Isolate Primary SSH Attacker IP`. Executing this command enforces the required configuration cleanly.
