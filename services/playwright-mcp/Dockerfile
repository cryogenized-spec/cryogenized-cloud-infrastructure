FROM node:22-bookworm
ARG MCP_VERSION=0.0.79
ENV PLAYWRIGHT_BROWSERS_PATH=/opt/pw-browsers
WORKDIR /opt/mcp
RUN npm install --omit=dev --save-exact @playwright/mcp@${MCP_VERSION} \
    && ./node_modules/.bin/playwright install --with-deps chromium \
    && mkdir -p /home/node/profile /home/node/output \
    && chown -R node:node /home/node/profile /home/node/output \
    && chmod -R a+rX /opt/pw-browsers
USER node
EXPOSE 8931
CMD ["./node_modules/.bin/mcp-server-playwright","--headless","--browser","chromium","--host","0.0.0.0","--port","8931","--user-data-dir","/home/node/profile","--shared-browser-context","--output-dir","/home/node/output"]
