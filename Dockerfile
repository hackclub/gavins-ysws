FROM dhi.io/bun:1-dev AS build
WORKDIR /app
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile
COPY . .
RUN bun run build && rm -rf node_modules && bun install --frozen-lockfile --production

FROM dhi.io/bun:1
WORKDIR /app
COPY --from=build --chown=65532:65532 /app/dist dist/
COPY --from=build --chown=65532:65532 /app/node_modules node_modules/
COPY --from=build --chown=65532:65532 /app/package.json /app/server.js ./
ENV NODE_ENV=production
ENV PORT=3001
USER 65532
EXPOSE 3001
CMD ["bun", "server.js"]
