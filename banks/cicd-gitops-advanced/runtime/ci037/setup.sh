#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/jade
cat <<'EOF' > /opt/gitops/gitlab/jade/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-jade | cicd-gitops-advanced/ci037)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing jade
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
