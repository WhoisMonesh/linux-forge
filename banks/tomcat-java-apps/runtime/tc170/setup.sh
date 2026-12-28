#!/usr/bin/env bash
mkdir -p /opt/tomcat-loyalty/conf
cat <<'EOF' > /opt/tomcat-loyalty/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc170) -->
<Context>
  <Resource LEGACY_DRIFT_TC170 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/loyalty" />
</Context>
EOF
