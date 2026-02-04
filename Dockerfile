FROM node:18-alpine

WORKDIR /app

# Copy all files
COPY . .

# Install root dependencies
RUN npm install

# Install server dependencies
WORKDIR /app/server
RUN npm install

# Install client dependencies and build
WORKDIR /app/client
RUN npm install && npm run build

WORKDIR /app

EXPOSE 5000

ENV NODE_ENV=production

CMD ["npm", "start"]
