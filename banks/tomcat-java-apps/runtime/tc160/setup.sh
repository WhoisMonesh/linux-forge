#!/usr/bin/env bash
mkdir -p /opt/tomcat-identity/conf
cat <<'EOF' > /opt/tomcat-identity/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc160) -->
<Context>
  <Resource LEGACY_DRIFT_TC160 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/identity" />
</Context>
EOF
