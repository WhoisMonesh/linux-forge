# [On-Call Handoff] K8s ConfigMap: app-cfg

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **K8s ConfigMap: app-cfg** (`C060`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/k8s/configmap-app-cfg.yaml`
- **Goal:** Ensure **`kind: ConfigMap`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/k8s/configmap-app-cfg.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
