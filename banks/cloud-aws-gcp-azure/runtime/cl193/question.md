# [Change Request] Azure ARM/Bicep Storage Spec for carbon

Production change ticket **CR-4002** requires bringing **`Azure ARM/Bicep Storage Spec for carbon`** back into baseline compliance.

- **Target config:** `/opt/cloud/azure/carbon.bicep`
- **Required state:** Must enforce **`stgcarbonlf`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/azure/carbon.bicep` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
