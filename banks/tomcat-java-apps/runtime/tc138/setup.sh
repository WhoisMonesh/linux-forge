#!/usr/bin/env bash
mkdir -p /opt/tomcat-crm/conf
cat <<'EOF' > /opt/tomcat-crm/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc138) -->
<Context>
  <Resource LEGACY_DRIFT_TC138 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/crm" />
</Context>
EOF
