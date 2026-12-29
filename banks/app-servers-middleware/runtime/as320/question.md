# [Change Request] Varnish Cache Backend: identity (varnish)

Production change ticket **CR-1350** requires bringing **`Varnish Cache Backend: identity (varnish)`** back into baseline compliance.

- **Target config:** `/etc/varnish/vcl.d/identity.vcl`
- **Required state:** Must enforce **`8820`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/varnish/vcl.d/identity.vcl` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
