#!/usr/bin/env bash
mkdir -p /opt/tomcat-fraud/conf
cat <<'EOF' > /opt/tomcat-fraud/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc153) -->
<Context>
  <Resource LEGACY_DRIFT_TC153 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/fraud" />
</Context>
EOF
