**Where to look:** Inspect `/etc/bind/zones/db.corp.internal` and `/etc/bind/named.conf.options`.

---

**How to inspect:** Run `grep -n api /etc/bind/zones/db.corp.internal` and `grep -n recursion /etc/bind/named.conf.options`.

---

**Fix strategy:** Replace `192.0.2.99` with `10.20.30.40` and change `recursion no;` to `recursion yes;`.
