**Where to look:** Start by inspecting `/etc/nftables.d/mercury.nft` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the configuration lines with `grep -n` and verify syntax with the corresponding tool (`nginx -t`, `nft`, `ip`, `ss`).

---

**Fix strategy:** Inspect `/etc/nftables.d/mercury.nft` first to locate the drifted setting. Update the line so it enforces `table inet mercury_filter` without deleting the rest of the file.
