# [SEV-2 Alert] Istio VirtualService: hr (istio)

Automated health checks flagged **Istio VirtualService: hr (istio)** (`SE049`) after a routine config audit.

- **Affected file:** `/opt/mesh/istio/vs-hr.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`hr.svc.cluster.local`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/istio/vs-hr.yaml` and remediate the faulty directive so **`hr.svc.cluster.local`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
