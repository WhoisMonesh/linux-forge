**Where to look:** Start by inspecting `/etc/coredns/conf.d/granite.corefile` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the configuration lines with `grep -n` and verify syntax with the corresponding tool (`nginx -t`, `nft`, `ip`, `ss`).

---

**Fix strategy:** Inspect `/etc/coredns/conf.d/granite.corefile` first to locate the drifted setting. Update the line so it enforces `granite.local:53` without deleting the rest of the file.
