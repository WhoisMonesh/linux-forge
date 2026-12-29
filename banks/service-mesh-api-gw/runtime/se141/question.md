# [On-Call Handoff] Envoy Cluster Config: cart (envoy)

Previous on-call escalated **Envoy Cluster Config: cart (envoy)** (`SE141`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/envoy/clusters/cart.yaml`
- **Goal:** Ensure **`name: cart_cluster`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/envoy/clusters/cart.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
