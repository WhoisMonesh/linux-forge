#!/usr/bin/env bash
mkdir -p /opt/tomcat-docs/conf
cat <<'EOF' > /opt/tomcat-docs/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc141) -->
<Context>
  <Resource LEGACY_DRIFT_TC141 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/docs" />
</Context>
EOF
