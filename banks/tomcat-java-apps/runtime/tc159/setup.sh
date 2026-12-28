#!/usr/bin/env bash
mkdir -p /opt/tomcat-hr/conf
cat <<'EOF' > /opt/tomcat-hr/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc159) -->
<Context>
  <Resource LEGACY_DRIFT_TC159 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/hr" />
</Context>
EOF
