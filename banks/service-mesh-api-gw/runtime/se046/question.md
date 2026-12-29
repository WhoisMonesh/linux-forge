# [SEV-2 Alert] Istio VirtualService: gw (istio)

Automated health checks flagged **Istio VirtualService: gw (istio)** (`SE046`) after a routine config audit.

- **Affected file:** `/opt/mesh/istio/vs-gw.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`gw.svc.cluster.local`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/istio/vs-gw.yaml` and remediate the faulty directive so **`gw.svc.cluster.local`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
