# [Change Request] Azure ARM/Bicep Storage Spec for mercury

Production change ticket **CR-3879** requires bringing **`Azure ARM/Bicep Storage Spec for mercury`** back into baseline compliance.

- **Target config:** `/opt/cloud/azure/mercury.bicep`
- **Required state:** Must enforce **`stgmercurylf`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/azure/mercury.bicep` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
