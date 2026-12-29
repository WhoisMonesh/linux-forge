# [Change Request] Varnish Cache Backend: flags (varnish)

Production change ticket **CR-3578** requires bringing **`Varnish Cache Backend: flags (varnish)`** back into baseline compliance.

- **Target config:** `/etc/varnish/vcl.d/flags.vcl`
- **Required state:** Must enforce **`8810`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/varnish/vcl.d/flags.vcl` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
