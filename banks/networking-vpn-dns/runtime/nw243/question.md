# [SEV-2 Alert] nftables Firewall Table for gamma

Automated health checks flagged **nftables Firewall Table for gamma** (`NW243`) after a routine config audit.

- **Affected file:** `/etc/nftables.d/gamma.nft`
- **Symptom:** Service compliance verification failed because the expected setting **`table inet gamma_filter`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/nftables.d/gamma.nft` and remediate the faulty directive so **`table inet gamma_filter`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
