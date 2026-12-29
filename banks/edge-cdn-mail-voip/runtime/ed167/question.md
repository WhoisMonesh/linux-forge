# [Compliance Audit Finding] Squid ACL Policy: git (squid)

Internal security & reliability review raised finding **AUD-7792** for **Squid ACL Policy: git (squid)**.

- **Evidence path:** `/etc/squid/conf.d/git.conf`
- **Control requirement:** Configuration must explicitly enforce **`allow_git`**.

**Acceptance Criteria:**
- Audit `/etc/squid/conf.d/git.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
