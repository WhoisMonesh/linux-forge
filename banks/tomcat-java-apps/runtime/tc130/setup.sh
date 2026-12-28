#!/usr/bin/env bash
mkdir -p /opt/tomcat-booking/conf
cat <<'EOF' > /opt/tomcat-booking/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc130) -->
<Context>
  <Resource LEGACY_DRIFT_TC130 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/booking" />
</Context>
EOF
