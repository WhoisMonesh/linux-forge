```bash
sed -i 's|maxmemory-policy noeviction|maxmemory-policy allkeys-lru|g' /etc/redis/redis.conf
sed -i 's|bind 0.0.0.0|bind 127.0.0.1|g' /etc/redis/redis.conf
sysctl -w vm.overcommit_memory=1
grep -nE 'bind|maxmemory-policy' /etc/redis/redis.conf
```

**Root cause & fix:** Redis used `noeviction` while exposed on `0.0.0.0`, and `vm.overcommit_memory=0` caused background save forks to fail.
