#!/usr/bin/env bash
mkdir -p /opt/tomcat-analytics/conf
cat <<'EOF' > /opt/tomcat-analytics/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc123) -->
<Context>
  <Resource LEGACY_DRIFT_TC123 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/analytics" />
</Context>
EOF
