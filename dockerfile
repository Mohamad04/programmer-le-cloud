
# image de départ
FROM alpine:3.20

# chemin de travail
WORKDIR /programmer-le-cloud

# installation des paquets système
RUN apk add --no-cache nodejs npm

# ajout utilisateur node et groupe node
RUN addgroup -S node && adduser -S -G node node

# downgrade des privilèges
RUN mkdir -p /home/node && \
    chown -R node:node /programmer-le-cloud /home/node

USER node

# copie des fichiers du dépôt
COPY --chown=node:node src/ ./src/
COPY --chown=node:node package.json package.json
COPY --chown=node:node package-lock.json package-lock.json
COPY --chown=node:node tsconfig.json tsconfig.json

# installation des dépendances avec npm
RUN npm install

# build avec npm
RUN npm run build

# port utilisé par l'application
EXPOSE 8000

# exécution
CMD ["npm", "run", "start"]
