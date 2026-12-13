
# Käytetään Node.js-ympäristöä Angularin rakentamiseen
FROM node:20 AS build

# Työhakemisto
WORKDIR /app

# Asennetaan riippuvuudet
COPY package*.json ./
RUN npm ci

# Kopioidaan projektin tiedostot
COPY . .

# Rakennetaan Angular-sovellus
RUN npm run build

# Käytetään Nginxiä sovelluksen tarjoamiseen
FROM nginx:alpine

# Kopioidaan Angularin valmiit tiedostot Nginxin kansioon
COPY --from=build /app/dist/angular-example/browser /usr/share/nginx/html

EXPOSE 80
