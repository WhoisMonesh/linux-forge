**Where to look:** Start by inspecting `/etc/systemd/system/daemon-webhook.service` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the config with `grep -n` and validate syntax using `nginx -t`, `haproxy -c -f`, or `apachectl configtest`.

---

**Fix strategy:** Inspect `/etc/systemd/system/daemon-webhook.service` first to locate the drifted setting. Use `systemctl daemon-reload && systemctl enable --now daemon-webhook.service`.
