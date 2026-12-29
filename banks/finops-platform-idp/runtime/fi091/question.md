# [Change Request] Crossplane Resource Claim: dns (xplane)

Production change ticket **CR-5158** requires bringing **`Crossplane Resource Claim: dns (xplane)`** back into baseline compliance.

- **Target config:** `/opt/idp/crossplane/dns.yaml`
- **Required state:** Must enforce **`name: dns-db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/crossplane/dns.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
