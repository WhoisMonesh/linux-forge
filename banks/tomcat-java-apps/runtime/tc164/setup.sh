#!/usr/bin/env bash
mkdir -p /opt/tomcat-invoice/conf
cat <<'EOF' > /opt/tomcat-invoice/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc164) -->
<Context>
  <Resource LEGACY_DRIFT_TC164 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/invoice" />
</Context>
EOF
