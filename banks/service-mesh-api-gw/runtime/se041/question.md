# [SEV-2 Alert] Istio VirtualService: fw (istio)

Automated health checks flagged **Istio VirtualService: fw (istio)** (`SE041`) after a routine config audit.

- **Affected file:** `/opt/mesh/istio/vs-fw.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`fw.svc.cluster.local`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/istio/vs-fw.yaml` and remediate the faulty directive so **`fw.svc.cluster.local`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
