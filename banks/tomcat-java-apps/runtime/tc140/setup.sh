#!/usr/bin/env bash
mkdir -p /opt/tomcat-data/conf
cat <<'EOF' > /opt/tomcat-data/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc140) -->
<Context>
  <Resource LEGACY_DRIFT_TC140 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/data" />
</Context>
EOF
