# [Change Request] Varnish Cache Backend: data (varnish)

Production change ticket **CR-1353** requires bringing **`Varnish Cache Backend: data (varnish)`** back into baseline compliance.

- **Target config:** `/etc/varnish/vcl.d/data.vcl`
- **Required state:** Must enforce **`8800`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/varnish/vcl.d/data.vcl` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
