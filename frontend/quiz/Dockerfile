FROM node:25-alpine@sha256:bdf2cca6fe3dabd014ea60163eca3f0f7015fbd5c7ee1b0e9ccb4ced6eb02ef4 AS build

# Apply available Alpine security updates
RUN apk update && apk upgrade --no-cache

WORKDIR /app

COPY package*.json package-lock.json ./

RUN npm ci

#COPY --chown=node:node . .
COPY --chown=node:node src ./src
COPY --chown=node:node public ./public
COPY --chown=node:node index.html vite.config.ts playwright.config.ts ./
COPY --chown=node:node tsconfig*.json ./

FROM node:25-alpine@sha256:bdf2cca6fe3dabd014ea60163eca3f0f7015fbd5c7ee1b0e9ccb4ced6eb02ef4 AS runtime

WORKDIR /app

# npm is build-only; its bundled dependencies are not needed at runtime.
RUN apk add --no-cache --upgrade \
      busybox=1.37.0-r32 \
      busybox-binsh=1.37.0-r32 \
      libcrypto3=3.5.10-r0 \
      libssl3=3.5.10-r0 \
      ssl_client=1.37.0-r32 && \
    rm -rf /usr/local/lib/node_modules/npm && \
    rm -f /usr/local/bin/npm /usr/local/bin/npx

COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/package.json /app/package-lock.json ./
COPY --from=build /app/src ./src
COPY --from=build /app/public ./public
COPY --from=build /app/index.html /app/vite.config.ts /app/playwright.config.ts ./
COPY --from=build /app/tsconfig*.json ./

RUN chown -R node:node /app

EXPOSE 3000

USER node

CMD ["node", "./node_modules/vite/bin/vite.js", "--host", "0.0.0.0"]
