# [Change Request] APISIX Upstream Spec: cache (apisix)

Production change ticket **CR-8378** requires bringing **`APISIX Upstream Spec: cache (apisix)`** back into baseline compliance.

- **Target config:** `/etc/apisix/upstreams/cache.yaml`
- **Required state:** Must enforce **`id: cache-up`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/apisix/upstreams/cache.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
