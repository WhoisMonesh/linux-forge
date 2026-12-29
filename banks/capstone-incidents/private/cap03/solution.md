```bash
sed -i 's|max_connections = 10|max_connections = 300|g' /etc/postgresql/16/main/conf.d/prod.conf
sed -i 's|shared_buffers = 128MB|shared_buffers = 2GB|g' /etc/postgresql/16/main/conf.d/prod.conf
sysctl -w net.core.somaxconn=4096
systemctl start postgresql
```

**Root cause & fix:** PostgreSQL was capped at `10` connections with `128MB` shared buffers, `somaxconn` dropped burst connections at `128`, and the database unit was stopped.
