# [SEV-2 Alert] nftables Firewall Table for falcon

Automated health checks flagged **nftables Firewall Table for falcon** (`NW265`) after a routine config audit.

- **Affected file:** `/etc/nftables.d/falcon.nft`
- **Symptom:** Service compliance verification failed because the expected setting **`table inet falcon_filter`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/nftables.d/falcon.nft` and remediate the faulty directive so **`table inet falcon_filter`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
