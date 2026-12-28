#!/usr/bin/env bash
mkdir -p /opt/tomcat-legal/conf
cat <<'EOF' > /opt/tomcat-legal/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc168) -->
<Context>
  <Resource LEGACY_DRIFT_TC168 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/legal" />
</Context>
EOF
