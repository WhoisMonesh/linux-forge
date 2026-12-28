#!/usr/bin/env bash
mkdir -p /opt/tomcat-auth/conf
cat <<'EOF' > /opt/tomcat-auth/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc127) -->
<Context>
  <Resource LEGACY_DRIFT_TC127 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/auth" />
</Context>
EOF
