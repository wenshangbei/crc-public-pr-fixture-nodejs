ARG BASE_IMAGE
FROM ${BASE_IMAGE}
USER 0
RUN curl --fail --silent --show-error --location --output /tmp/node.tar.gz \
      https://nodejs.org/dist/v24.11.1/node-v24.11.1-linux-arm64.tar.gz \
 && echo '0dc93ec5c798b0d347f068db6d205d03dea9a71765e6a53922b682b91265d71f  /tmp/node.tar.gz' | sha256sum --check \
 && tar -xzf /tmp/node.tar.gz --strip-components=1 -C /usr/local \
 && rm /tmp/node.tar.gz
USER 1001:0
