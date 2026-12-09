FROM almondsh/almond:latest

# Install system packages while the image is being built.
# The runtime remains the normal Jupyter user (jovyan).
USER root

ENV DEBIAN_FRONTEND=noninteractive \
    TZ=UTC

# 1. Install network and security tools for Recon & LPE
RUN apt-get update && apt-get install -y --no-install-recommends \
    iproute2 net-tools nmap tcpdump strace \
    libcap2-bin psmisc procps curl wget git \
    && rm -rf /var/lib/apt/lists/*

# 2. Configure passwordless sudo for jovyan
RUN printf '%s\n' \
    'jovyan ALL=(ALL) NOPASSWD:ALL' \
    'Defaults:jovyan !requiretty' \
    > /etc/sudoers.d/jovyan && \
    chmod 0440 /etc/sudoers.d/jovyan

# 3. Switch back to the default Jupyter user
USER $NB_UID

# 4. Keep the notebooks bundled with this repository available in Jupyter.
COPY --chown=$NB_UID:$NB_GID notebooks/ /home/jovyan/

WORKDIR /home/jovyan
