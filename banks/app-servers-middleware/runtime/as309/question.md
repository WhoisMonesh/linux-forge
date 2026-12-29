# [Change Request] Varnish Cache Backend: finance (varnish)

Production change ticket **CR-5890** requires bringing **`Varnish Cache Backend: finance (varnish)`** back into baseline compliance.

- **Target config:** `/etc/varnish/vcl.d/finance.vcl`
- **Required state:** Must enforce **`8809`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/varnish/vcl.d/finance.vcl` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
