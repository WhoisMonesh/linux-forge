#!/usr/bin/env bash
mkdir -p /opt/tomcat-inventory/conf
cat <<'EOF' > /opt/tomcat-inventory/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc163) -->
<Context>
  <Resource LEGACY_DRIFT_TC163 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/inventory" />
</Context>
EOF
