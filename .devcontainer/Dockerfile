FROM mcr.microsoft.com/devcontainers/base:ubuntu-22.04
ENV DEBIAN_FRONTEND=noninteractive

ENV pip_packages="ansible cryptography pywinrm kerberos requests_kerberos passlib msrest PyVmomi pymssql"

# Install system deps
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        apt-transport-https \
        gcc \
        ca-certificates \
        curl \
        git \
        gnupg \
        jq \
        krb5-user \
        krb5-config \
        libffi-dev \
        libkrb5-dev \
        libssl-dev \
        lsb-release \
        openssh-client \
        python3-dev \
        python3-gssapi \
        python3-pip \
        python3-netaddr \
        python3-jmespath \
        python3-setuptools \
        python3-wheel \
        python3-pymssql \
        python3-venv \
        sshpass \
        unzip \
    && apt-get update \
    && rm -rf /var/lib/apt/lists/* \
    && apt-get clean

# Create and activate Python virtualenv
RUN python3 -m venv /opt/ansible_venv
ENV VIRTUAL_ENV=/opt/ansible_venv
ENV PATH="$VIRTUAL_ENV/bin:$PATH"

# Upgrade pip & install Python deps
#ts:skip=AC_DOCKER_0010
RUN pip install --upgrade pip --no-cache-dir \
    && pip install $pip_packages --no-cache-dir \
    && pip install azure-keyvault-secrets==4.8.0 --no-cache-dir \
    && pip install pre-commit --no-cache-dir

# Copy Ansible requirements and install collections
COPY ansible/requirements.yml /tmp/requirements.yml
RUN /opt/ansible_venv/bin/ansible-galaxy collection install -r /tmp/requirements.yml
