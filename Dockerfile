FROM jenkins/jenkins:2.551-jdk21

# Switch to root to install dependencies if needed (optional)
USER root

# Switch back to jenkins user
USER jenkins

# Install dependencies required by the ownership plugin
RUN jenkins-plugin-cli --plugins \
    matrix-project \
    matrix-auth \
    font-awesome-api \
    mailer \
    apache-httpcomponents-client-4-api \
    display-url-api \
    jackson2-api \
    bouncycastle-api \
    structs \
    workflow-step-api \
    script-security \
    workflow-api \
    workflow-support \
    scm-api \
    workflow-cps \
    cloudbees-folder \
    role-strategy \
    authorize-project \
    token-macro

# Copy the built plugin into the plugins directory
COPY --chown=jenkins:jenkins target/ownership-techwave.hpi /usr/share/jenkins/ref/plugins/ownership.hpi

# Skip the setup wizard to get straight to testing
ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=false"
