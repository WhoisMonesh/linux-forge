# [Compliance Audit Finding] Loki Log Shipper Pipeline: waf-blocks

Internal security & reliability review raised finding **AUD-9633** for **Loki Log Shipper Pipeline: waf-blocks**.

- **Evidence path:** `/opt/logging/waf-blocks.yml`
- **Control requirement:** Configuration must explicitly enforce **`name: waf-blocks`**.

**Acceptance Criteria:**
- Audit `/opt/logging/waf-blocks.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
