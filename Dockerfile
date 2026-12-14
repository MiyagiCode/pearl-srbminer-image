# Ready-to-mine Pearl image for SaladCloud.
# Same base, miner version, pool and settings as the old start command, but the apt packages
# and SRBMiner are baked in at build time, so a new card starts mining seconds after its
# container starts instead of spending billed time on apt-get and a GitHub download.
FROM docker.io/nvidia/cuda:12.8.0-runtime-ubuntu22.04

ARG SRB_VER=3.9.6
ARG SRB_FILE=SRBMiner-Multi-3-9-6-Linux.tar.gz
ARG SRB_MD5=0ae23e64ac3a328e829973a380fc9995

RUN export DEBIAN_FRONTEND=noninteractive \
 && apt-get update \
 && apt-get install -y --no-install-recommends wget ca-certificates ocl-icd-libopencl1 \
 && cd /opt \
 && wget -q "https://github.com/doktor83/SRBMiner-Multi/releases/download/${SRB_VER}/${SRB_FILE}" \
 && echo "${SRB_MD5}  ${SRB_FILE}" | md5sum -c - \
 && tar xf "${SRB_FILE}" \
 && rm "${SRB_FILE}" \
 && mv /opt/SRBMiner-Multi-* /opt/srbminer \
 && rm -rf /var/lib/apt/lists/*
# wget stays: SRBMiner calls it at run time for its dev-fee setup and refuses to mine without it.

COPY start.sh /opt/start.sh
RUN chmod +x /opt/start.sh

# WALLET comes from the Salad container group's environment, as before.
# Our own entrypoint replaces NVIDIA's banner script (the miner exits under it).
ENTRYPOINT ["/opt/start.sh"]
CMD []
