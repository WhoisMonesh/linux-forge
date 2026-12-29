#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/legacy
cat <<'EOF' > /opt/gitops/gitlab/legacy/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-legac | cicd-gitops-advanced/ci043)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing legacy
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
