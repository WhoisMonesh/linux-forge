# [Change Request] APISIX Upstream Spec: cdn (apisix)

Production change ticket **CR-9179** requires bringing **`APISIX Upstream Spec: cdn (apisix)`** back into baseline compliance.

- **Target config:** `/etc/apisix/upstreams/cdn.yaml`
- **Required state:** Must enforce **`id: cdn-up`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/apisix/upstreams/cdn.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
