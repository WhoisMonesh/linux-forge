# [Post-Deploy Regression] TF Security Group: OpenTelemetry OTLP HTTP SG

Following the latest release window, canary verification caught a regression on **TF Security Group: OpenTelemetry OTLP HTTP SG** (`T105`).

- **Host / File:** `/opt/terraform/security/sg_otel_4318.tf`
- **Expected baseline:** **`from_port = 4318`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/security/sg_otel_4318.tf` without replacing the entire file with a stub.
- Restore **`from_port = 4318`** and confirm the configuration parses cleanly.
