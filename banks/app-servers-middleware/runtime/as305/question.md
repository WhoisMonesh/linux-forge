# [Change Request] Varnish Cache Backend: events (varnish)

Production change ticket **CR-7104** requires bringing **`Varnish Cache Backend: events (varnish)`** back into baseline compliance.

- **Target config:** `/etc/varnish/vcl.d/events.vcl`
- **Required state:** Must enforce **`8805`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/varnish/vcl.d/events.vcl` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
