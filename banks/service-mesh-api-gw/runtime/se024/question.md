# [SEV-2 Alert] Istio VirtualService: core (istio)

Automated health checks flagged **Istio VirtualService: core (istio)** (`SE024`) after a routine config audit.

- **Affected file:** `/opt/mesh/istio/vs-core.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`core.svc.cluster.local`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/istio/vs-core.yaml` and remediate the faulty directive so **`core.svc.cluster.local`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
