#!/usr/bin/env bash
mkdir -p /opt/tomcat-graphql/conf
cat <<'EOF' > /opt/tomcat-graphql/conf/tomcat-users.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Production XML config: tomcat-users.xml (tc216) -->
<configuration id="tc216">
  <metadata>
    <service>tomcat-rbac-role-config-for-</service>
    <environment>production</environment>
  </metadata>
  <settings>
    <tomcat-users>
      <role rolename="manager-script"/>
      <user LEGACY_DRIFT_TC216 password="CHANGE_ME" roles="manager-script"/>
    </tomcat-users>
  </settings>
</configuration>
EOF
chmod 0644 /opt/tomcat-graphql/conf/tomcat-users.xml
