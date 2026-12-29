**Where to look:** Start by inspecting `/etc/wireguard/wg-epsilon.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the configuration lines with `grep -n` and verify syntax with the corresponding tool (`nginx -t`, `nft`, `ip`, `ss`).

---

**Fix strategy:** Inspect `/etc/wireguard/wg-epsilon.conf` first to locate the drifted setting. Update the line so it enforces `ListenPort = 51824` without deleting the rest of the file. Remember to set mode `0600` with `chmod`.
