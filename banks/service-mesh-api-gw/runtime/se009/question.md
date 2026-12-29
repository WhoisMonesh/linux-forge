# [SEV-2 Alert] Istio VirtualService: bak (istio)

Automated health checks flagged **Istio VirtualService: bak (istio)** (`SE009`) after a routine config audit.

- **Affected file:** `/opt/mesh/istio/vs-bak.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`bak.svc.cluster.local`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/istio/vs-bak.yaml` and remediate the faulty directive so **`bak.svc.cluster.local`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
