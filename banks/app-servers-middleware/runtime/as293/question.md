# [Change Request] Varnish Cache Backend: cdn (varnish)

Production change ticket **CR-9532** requires bringing **`Varnish Cache Backend: cdn (varnish)`** back into baseline compliance.

- **Target config:** `/etc/varnish/vcl.d/cdn.vcl`
- **Required state:** Must enforce **`8793`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/varnish/vcl.d/cdn.vcl` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
