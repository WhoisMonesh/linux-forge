# [Change Request] Varnish Cache Backend: booking (varnish)

Production change ticket **CR-5233** requires bringing **`Varnish Cache Backend: booking (varnish)`** back into baseline compliance.

- **Target config:** `/etc/varnish/vcl.d/booking.vcl`
- **Required state:** Must enforce **`8790`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/varnish/vcl.d/booking.vcl` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
