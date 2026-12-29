**Where to look:** Start by inspecting `/etc/keepalived/conf.d/horizon.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the configuration lines with `grep -n` and verify syntax with the corresponding tool (`nginx -t`, `nft`, `ip`, `ss`).

---

**Fix strategy:** Inspect `/etc/keepalived/conf.d/horizon.conf` first to locate the drifted setting. Update the line so it enforces `10.60.35.254` without deleting the rest of the file.
