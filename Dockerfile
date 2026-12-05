FROM node:22-bookworm-slim
WORKDIR /app
COPY app-source.zip /tmp/app-source.zip
RUN apt-get update && apt-get install -y --no-install-recommends unzip && unzip -q /tmp/app-source.zip -d /app && rm /tmp/app-source.zip && npm install --legacy-peer-deps
RUN npm run build
ENV NODE_ENV=production
ENV PORT=10000
EXPOSE 10000
CMD ["npx", "tsx", "server.ts"]
