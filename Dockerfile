FROM node:26-alpine

ARG VERSION
LABEL version="SMTP2Graph v${VERSION}"

# HKJF: Alpine packages up to date. npm, npx and corepack are not needed at runtime; their
# bundled dependencies would only add attack surface (and scanner findings).
RUN apk upgrade --no-cache \
 && rm -rf /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/corepack \
           /usr/local/bin/npm /usr/local/bin/npx /usr/local/bin/corepack

# Add SMTP2Graph binary
COPY dist/server.js /bin/smtp2graph.js
COPY docker/startup.sh /bin/
COPY docker/test.sh /bin/

# Set execute permissions
RUN chmod +x /bin/startup.sh
RUN chmod +x /bin/test.sh

WORKDIR /data
VOLUME /data
EXPOSE 587
ENTRYPOINT startup.sh
