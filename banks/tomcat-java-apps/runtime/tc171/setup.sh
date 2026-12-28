#!/usr/bin/env bash
mkdir -p /opt/tomcat-mail/conf
cat <<'EOF' > /opt/tomcat-mail/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc171) -->
<Context>
  <Resource LEGACY_DRIFT_TC171 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/mail" />
</Context>
EOF
