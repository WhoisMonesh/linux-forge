# [SEV-2 Alert] Debezium Connector JSON: cart (cdc)

Automated health checks flagged **Debezium Connector JSON: cart (cdc)** (`DA265`) after a routine config audit.

- **Affected file:** `/opt/data/debezium/cart.json`
- **Symptom:** Service compliance verification failed because the expected setting **`cdc-cart`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/debezium/cart.json` and remediate the faulty directive so **`cdc-cart`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
