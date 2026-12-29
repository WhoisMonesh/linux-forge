# [Change Request] Varnish Cache Backend: docs (varnish)

Production change ticket **CR-4893** requires bringing **`Varnish Cache Backend: docs (varnish)`** back into baseline compliance.

- **Target config:** `/etc/varnish/vcl.d/docs.vcl`
- **Required state:** Must enforce **`8801`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/varnish/vcl.d/docs.vcl` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
