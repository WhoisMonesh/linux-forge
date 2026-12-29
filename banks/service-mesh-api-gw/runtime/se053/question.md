# [SEV-2 Alert] Istio VirtualService: ing (istio)

Automated health checks flagged **Istio VirtualService: ing (istio)** (`SE053`) after a routine config audit.

- **Affected file:** `/opt/mesh/istio/vs-ing.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`ing.svc.cluster.local`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/istio/vs-ing.yaml` and remediate the faulty directive so **`ing.svc.cluster.local`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
