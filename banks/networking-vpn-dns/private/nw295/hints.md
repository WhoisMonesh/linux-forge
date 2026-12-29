**Where to look:** Start by inspecting `/etc/nftables.d/oasis.nft` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the configuration lines with `grep -n` and verify syntax with the corresponding tool (`nginx -t`, `nft`, `ip`, `ss`).

---

**Fix strategy:** Inspect `/etc/nftables.d/oasis.nft` first to locate the drifted setting. Update the line so it enforces `table inet oasis_filter` without deleting the rest of the file.
