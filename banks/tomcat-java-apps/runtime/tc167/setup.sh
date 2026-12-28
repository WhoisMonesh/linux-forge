#!/usr/bin/env bash
mkdir -p /opt/tomcat-ledger/conf
cat <<'EOF' > /opt/tomcat-ledger/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc167) -->
<Context>
  <Resource LEGACY_DRIFT_TC167 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/ledger" />
</Context>
EOF
