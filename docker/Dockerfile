# --- build the client ---
FROM node:20-alpine AS build
WORKDIR /app/board
COPY app/board/package.json app/board/package-lock.json ./
RUN npm ci
COPY app/board/vite.config.js ./
COPY app/board/client ./client
COPY app/board/src ./src
RUN npm run build

# --- runtime ---
FROM node:20-alpine
WORKDIR /app/board
COPY app/board/package.json app/board/package-lock.json ./
RUN npm ci --omit=dev
COPY app/board/src ./src
COPY --from=build /app/board/dist ./dist
EXPOSE 3000
ENV PORT=3000
USER node
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://localhost:3000/ >/dev/null 2>&1 || exit 1
CMD ["node", "src/index.js"]
