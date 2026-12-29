**Where to look:** Inspect `/etc/haproxy/haproxy.cfg` and `/etc/apache2/sites-available/edge-tls.conf`.

---

**How to inspect:** Run `haproxy -c -f /etc/haproxy/haproxy.cfg` and `apachectl configtest`.

---

**Fix strategy:** Change HAProxy backend port to `8080` and enforce `SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1`.
