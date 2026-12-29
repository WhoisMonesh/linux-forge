# [Post-Deploy Regression] Backstage Component YAML: dns (backstage)

Following the latest release window, canary verification caught a regression on **Backstage Component YAML: dns (backstage)** (`FI029`).

- **Host / File:** `/opt/idp/backstage/dns.yaml`
- **Expected baseline:** **`owner: team-dns`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/backstage/dns.yaml` without replacing the entire file with a stub.
- Restore **`owner: team-dns`** and confirm the configuration parses cleanly.
