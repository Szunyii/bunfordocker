# syntax=docker/dockerfile:1

# A projekt Bun-t használ, ezért a hivatalos Bun image-ből indulunk.
ARG BUN_VERSION=1

FROM oven/bun:${BUN_VERSION}-alpine

# Alapból production környezet.
ENV NODE_ENV=production

WORKDIR /usr/src/app

# Függőségek telepítése külön lépésként, a Docker cache kihasználásához.
# A bun.lock-ot használjuk (nem package-lock.json-t), így reprodukálható a build.
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile --production

# A többi forrásfájl bemásolása.
COPY . .

# Az alkalmazást nem root felhasználóként futtatjuk (a bun image-ben van "bun" user).
USER bun

# A port, amin az app figyel.
EXPOSE 3003

# Az alkalmazás indítása.
CMD ["bun", "run", "index.ts"]
