#!/usr/bin/env bash
mkdir -p /opt/tomcat-erp/conf
cat <<'EOF' > /opt/tomcat-erp/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc144) -->
<Context>
  <Resource LEGACY_DRIFT_TC144 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/erp" />
</Context>
EOF
