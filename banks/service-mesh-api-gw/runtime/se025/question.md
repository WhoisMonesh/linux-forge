# [SEV-2 Alert] Istio VirtualService: crm (istio)

Automated health checks flagged **Istio VirtualService: crm (istio)** (`SE025`) after a routine config audit.

- **Affected file:** `/opt/mesh/istio/vs-crm.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`crm.svc.cluster.local`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/istio/vs-crm.yaml` and remediate the faulty directive so **`crm.svc.cluster.local`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
