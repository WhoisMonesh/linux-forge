**Where to look:** Start by inspecting `/etc/nftables.d/gamma.nft` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the configuration lines with `grep -n` and verify syntax with the corresponding tool (`nginx -t`, `nft`, `ip`, `ss`).

---

**Fix strategy:** Inspect `/etc/nftables.d/gamma.nft` first to locate the drifted setting. Update the line so it enforces `table inet gamma_filter` without deleting the rest of the file.
