# [On-Call Handoff] Squid ACL Policy: mesh (squid)

Previous on-call escalated **Squid ACL Policy: mesh (squid)** (`ED185`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/squid/conf.d/mesh.conf`
- **Goal:** Ensure **`allow_mesh`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/squid/conf.d/mesh.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
