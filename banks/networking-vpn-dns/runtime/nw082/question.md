# [Change Request] CoreDNS Corefile Block for echo.local

Production change ticket **CR-7433** requires bringing **`CoreDNS Corefile Block for echo.local`** back into baseline compliance.

- **Target config:** `/etc/coredns/conf.d/echo.corefile`
- **Required state:** Must enforce **`echo.local:53`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/coredns/conf.d/echo.corefile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
