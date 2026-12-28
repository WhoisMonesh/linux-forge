#!/usr/bin/env bash
mkdir -p /opt/tomcat-metrics/conf
cat <<'EOF' > /opt/tomcat-metrics/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc175) -->
<Context>
  <Resource LEGACY_DRIFT_TC175 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/metrics" />
</Context>
EOF
