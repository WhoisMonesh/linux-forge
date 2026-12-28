#!/usr/bin/env bash
mkdir -p /opt/tomcat-dashboard/conf
cat <<'EOF' > /opt/tomcat-dashboard/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc139) -->
<Context>
  <Resource LEGACY_DRIFT_TC139 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/dashboard" />
</Context>
EOF
