# [Change Request] Azure ARM/Bicep Storage Spec for zeta

Production change ticket **CR-6648** requires bringing **`Azure ARM/Bicep Storage Spec for zeta`** back into baseline compliance.

- **Target config:** `/opt/cloud/azure/zeta.bicep`
- **Required state:** Must enforce **`stgzetalf`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/azure/zeta.bicep` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
