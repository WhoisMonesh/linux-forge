# [Change Request] Azure ARM/Bicep Storage Spec for crown

Production change ticket **CR-5872** requires bringing **`Azure ARM/Bicep Storage Spec for crown`** back into baseline compliance.

- **Target config:** `/opt/cloud/azure/crown.bicep`
- **Required state:** Must enforce **`stgcrownlf`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/azure/crown.bicep` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
