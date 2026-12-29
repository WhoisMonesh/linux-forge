#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/ember
cat <<'EOF' > /opt/gitops/gitlab/ember/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-ember | cicd-gitops-advanced/ci024)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing ember
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
