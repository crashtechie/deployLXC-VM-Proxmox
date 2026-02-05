# Terraform Development Container
FROM hashicorp/terraform:1.5

# Install additional tools for development
RUN apk add --no-cache \
    bash \
    git \
    vim \
    nano \
    curl \
    jq \
    openssh-client \
    ca-certificates

# Install terraform-docs for documentation generation
RUN wget -qO- https://github.com/terraform-docs/terraform-docs/releases/download/v0.16.0/terraform-docs-v0.16.0-linux-amd64.tar.gz | \
    tar xz -C /usr/local/bin terraform-docs

# Install tflint for linting
RUN wget -qO- https://github.com/terraform-linters/tflint/releases/download/v0.48.0/tflint_linux_amd64.zip | \
    unzip -d /usr/local/bin -

# Set up bash as default shell
SHELL ["/bin/bash", "-c"]

# Create workspace directory
WORKDIR /workspace/proxmox-terraform

# Set up bash prompt and aliases
RUN echo 'export PS1="\[\e[32m\]terraform-dev\[\e[m\]:\[\e[34m\]\w\[\e[m\]$ "' >> /root/.bashrc && \
    echo 'alias tf="terraform"' >> /root/.bashrc && \
    echo 'alias tfi="terraform init"' >> /root/.bashrc && \
    echo 'alias tfp="terraform plan"' >> /root/.bashrc && \
    echo 'alias tfa="terraform apply"' >> /root/.bashrc && \
    echo 'alias tfv="terraform validate"' >> /root/.bashrc && \
    echo 'alias tff="terraform fmt"' >> /root/.bashrc && \
    echo 'alias tfs="terraform state list"' >> /root/.bashrc

# Default command
CMD ["/bin/bash"]
