#!/usr/bin/env bash
mkdir -p /opt/tomcat-checkout/conf
cat <<'EOF' > /opt/tomcat-checkout/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc135) -->
<Context>
  <Resource LEGACY_DRIFT_TC135 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/checkout" />
</Context>
EOF
