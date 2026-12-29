**Where to look:** Check `/etc/docker/daemon.json` and `systemctl status docker`.

---

**How to inspect:** Run `cat /etc/docker/daemon.json` and `jq . /etc/docker/daemon.json`.

---

**Fix strategy:** Change `mtu` to `1450`, `log-driver` to `json-file`, and start `docker`.
