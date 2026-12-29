# [Change Request] Azure ARM/Bicep Storage Spec for lunar

Production change ticket **CR-8436** requires bringing **`Azure ARM/Bicep Storage Spec for lunar`** back into baseline compliance.

- **Target config:** `/opt/cloud/azure/lunar.bicep`
- **Required state:** Must enforce **`stglunarlf`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/azure/lunar.bicep` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
