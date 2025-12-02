FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
# Prefer npm ci in CI when lockfile is present for deterministic installs
RUN if [ -f package-lock.json ]; then npm ci --only=production; else npm install --only=production; fi
COPY . .
CMD ["npm", "start"]
