#!/usr/bin/env bash
mkdir -p /opt/tomcat-api/conf
cat <<'EOF' > /opt/tomcat-api/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc124) -->
<Context>
  <Resource LEGACY_DRIFT_TC124 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/api" />
</Context>
EOF
