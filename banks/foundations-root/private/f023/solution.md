```bash
groupadd messaging
useradd -r -s /usr/sbin/nologin -G messaging wendy-msg
id wendy-msg
```

**Root cause & fix:** The required account/group state for `Provision RabbitMQ Broker User (wendy-msg)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
