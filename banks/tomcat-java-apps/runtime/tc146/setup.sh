#!/usr/bin/env bash
mkdir -p /opt/tomcat-export/conf
cat <<'EOF' > /opt/tomcat-export/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc146) -->
<Context>
  <Resource LEGACY_DRIFT_TC146 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/export" />
</Context>
EOF
