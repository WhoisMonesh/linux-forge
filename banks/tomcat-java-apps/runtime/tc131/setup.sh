#!/usr/bin/env bash
mkdir -p /opt/tomcat-cart/conf
cat <<'EOF' > /opt/tomcat-cart/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc131) -->
<Context>
  <Resource LEGACY_DRIFT_TC131 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/cart" />
</Context>
EOF
