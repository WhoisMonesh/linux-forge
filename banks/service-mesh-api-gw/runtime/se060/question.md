# [SEV-2 Alert] Istio VirtualService: map (istio)

Automated health checks flagged **Istio VirtualService: map (istio)** (`SE060`) after a routine config audit.

- **Affected file:** `/opt/mesh/istio/vs-map.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`map.svc.cluster.local`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/istio/vs-map.yaml` and remediate the faulty directive so **`map.svc.cluster.local`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
