# [Post-Deploy Regression] SSSD Domain Profile: cli (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: cli (sssd)** (`IA146`).

- **Host / File:** `/etc/sssd/conf.d/cli.conf`
- **Expected baseline:** **`[domain/cli.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/cli.conf` without replacing the entire file with a stub.
- Restore **`[domain/cli.internal]`** and confirm the configuration parses cleanly.
