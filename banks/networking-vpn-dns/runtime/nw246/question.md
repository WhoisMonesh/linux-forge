# [SEV-2 Alert] nftables Firewall Table for zeta

Automated health checks flagged **nftables Firewall Table for zeta** (`NW246`) after a routine config audit.

- **Affected file:** `/etc/nftables.d/zeta.nft`
- **Symptom:** Service compliance verification failed because the expected setting **`table inet zeta_filter`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/nftables.d/zeta.nft` and remediate the faulty directive so **`table inet zeta_filter`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
