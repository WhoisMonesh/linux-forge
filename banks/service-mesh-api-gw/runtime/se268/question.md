# [Compliance Audit Finding] APISIX Upstream Spec: chat (apisix)

Internal security & reliability review raised finding **AUD-4997** for **APISIX Upstream Spec: chat (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/chat.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: chat-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/chat.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
