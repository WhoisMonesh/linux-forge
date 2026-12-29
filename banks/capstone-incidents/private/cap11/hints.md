**Where to look:** Inspect `/etc/redis/redis.conf` and `sysctl vm.overcommit_memory`.

---

**How to inspect:** Run `grep -nE 'bind|maxmemory-policy' /etc/redis/redis.conf` and `sysctl vm.overcommit_memory`.

---

**Fix strategy:** Change `noeviction` → `allkeys-lru`, `bind 0.0.0.0` → `bind 127.0.0.1`, and set `vm.overcommit_memory=1`.
