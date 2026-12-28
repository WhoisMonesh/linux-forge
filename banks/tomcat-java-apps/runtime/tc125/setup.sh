#!/usr/bin/env bash
mkdir -p /opt/tomcat-assets/conf
cat <<'EOF' > /opt/tomcat-assets/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc125) -->
<Context>
  <Resource LEGACY_DRIFT_TC125 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/assets" />
</Context>
EOF
