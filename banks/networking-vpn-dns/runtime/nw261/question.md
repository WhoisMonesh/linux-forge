# [SEV-2 Alert] nftables Firewall Table for drift

Automated health checks flagged **nftables Firewall Table for drift** (`NW261`) after a routine config audit.

- **Affected file:** `/etc/nftables.d/drift.nft`
- **Symptom:** Service compliance verification failed because the expected setting **`table inet drift_filter`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/nftables.d/drift.nft` and remediate the faulty directive so **`table inet drift_filter`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
