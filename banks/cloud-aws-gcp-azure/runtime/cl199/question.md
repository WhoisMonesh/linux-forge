# [Change Request] Azure ARM/Bicep Storage Spec for core

Production change ticket **CR-6765** requires bringing **`Azure ARM/Bicep Storage Spec for core`** back into baseline compliance.

- **Target config:** `/opt/cloud/azure/core.bicep`
- **Required state:** Must enforce **`stgcorelf`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/azure/core.bicep` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
