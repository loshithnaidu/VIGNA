FROM node:24-alpine

WORKDIR /app

RUN apk add --no-cache curl su-exec \
  && addgroup -S vigna \
  && adduser -S -G vigna vigna

COPY package*.json ./
COPY shared/package.json ./shared/
COPY server/package.json ./server/
COPY client/package.json ./client/

RUN npm ci

COPY . .

RUN npm run build

ENV NODE_ENV=production
ENV DATA_DIR=/app/data
ENV VIGNA_OLLAMA_MODEL=qwen2.5:1.5b

EXPOSE 3001
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 CMD curl -fsS http://localhost:3001/api/health || exit 1

COPY docker-entrypoint.sh /usr/local/bin/vigna-entrypoint.sh
RUN sed -i 's/\r$//' /usr/local/bin/vigna-entrypoint.sh \
  && chmod +x /usr/local/bin/vigna-entrypoint.sh

CMD ["vigna-entrypoint.sh"]
