# [Change Request] APISIX Upstream Spec: core (apisix)

Production change ticket **CR-7679** requires bringing **`APISIX Upstream Spec: core (apisix)`** back into baseline compliance.

- **Target config:** `/etc/apisix/upstreams/core.yaml`
- **Required state:** Must enforce **`id: core-up`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/apisix/upstreams/core.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
