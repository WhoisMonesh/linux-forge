# [Post-Deploy Regression] Non-Root Dockerfile for ubuntu-ci

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Non-Root Dockerfile for ubuntu-ci** (`C020`).

- **Host / File:** `/opt/dockerfiles/ubuntu-ci/Dockerfile`
- **Expected baseline:** **`FROM ubuntu:24.04`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/dockerfiles/ubuntu-ci/Dockerfile` without replacing the entire file with a stub.
- Restore **`FROM ubuntu:24.04`** and confirm the configuration parses cleanly.
