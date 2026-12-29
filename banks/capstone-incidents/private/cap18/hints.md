**Where to look:** Inspect `/opt/kafka/config/server.properties`.

---

**How to inspect:** Run `grep -nE 'advertised|retention' /opt/kafka/config/server.properties`.

---

**Fix strategy:** Change `localhost:9092` to `kafka.corp.internal:9092` and raise retention from `1` to `168`.
