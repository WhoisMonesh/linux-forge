# [On-Call Handoff] APISIX Upstream Spec: grpc (apisix)

Previous on-call escalated **APISIX Upstream Spec: grpc (apisix)** (`SE293`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/apisix/upstreams/grpc.yaml`
- **Goal:** Ensure **`id: grpc-up`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/apisix/upstreams/grpc.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
