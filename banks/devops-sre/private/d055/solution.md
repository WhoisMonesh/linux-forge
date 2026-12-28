```bash
mkdir -p /root/incidents
nmcli > /root/incidents/inc-nmcli.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save NetworkManager Status`. Executing this command enforces the required configuration cleanly.
