# The tag says which version; the digest makes it that exact image, since a tag can be moved (NFR-10).
FROM oven/bun:1.5.0-alpine@sha256:7e147893b5d516a55e86dddb9e2613c9ff255533f43d88ae870f5fc86e897645
WORKDIR /app
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile --production --ignore-scripts
COPY tsconfig.json ./
COPY src ./src
COPY scripts ./scripts
COPY migrations ./migrations
USER bun
EXPOSE 3000
CMD ["bun", "run", "src/main.ts"]
