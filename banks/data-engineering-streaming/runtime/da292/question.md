# [Change Request] Debezium Connector JSON: gql (cdc)

Production change ticket **CR-6909** requires bringing **`Debezium Connector JSON: gql (cdc)`** back into baseline compliance.

- **Target config:** `/opt/data/debezium/gql.json`
- **Required state:** Must enforce **`cdc-gql`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/debezium/gql.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
