**Where to look:** Start by inspecting `/etc/apisix/upstreams/git.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/apisix/upstreams/git.yaml` first to locate the drifted setting. Update the line so it enforces `id: git-up` without deleting the rest of the file.
