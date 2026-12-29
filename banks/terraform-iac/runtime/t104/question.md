# [Change Request] TF Security Group: OpenTelemetry OTLP gRPC SG

Production change ticket **CR-4434** requires bringing **`TF Security Group: OpenTelemetry OTLP gRPC SG`** back into baseline compliance.

- **Target config:** `/opt/terraform/security/sg_otel_4317.tf`
- **Required state:** Must enforce **`from_port = 4317`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/security/sg_otel_4317.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
