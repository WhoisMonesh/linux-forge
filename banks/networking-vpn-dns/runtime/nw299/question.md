# [SEV-2 Alert] nftables Firewall Table for oxide

Automated health checks flagged **nftables Firewall Table for oxide** (`NW299`) after a routine config audit.

- **Affected file:** `/etc/nftables.d/oxide.nft`
- **Symptom:** Service compliance verification failed because the expected setting **`table inet oxide_filter`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/nftables.d/oxide.nft` and remediate the faulty directive so **`table inet oxide_filter`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
