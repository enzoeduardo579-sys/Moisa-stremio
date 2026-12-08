FROM node:20-slim

RUN apt-get update && apt-get install -y curl git ca-certificates && rm -rf /var/lib/apt/lists/*

# Baixa o TorrServer (Motor 4K)
RUN curl -L https://github.com -o /usr/local/bin/torrserver && chmod +x /usr/local/bin/torrserver

# Baixa o Moisa Addon
WORKDIR /app
RUN git clone https://github.com . && npm install --production

RUN mkdir -p /data

# Inicia o TorrServer e o Moisa juntos na porta 8000
CMD sh -c "/usr/local/bin/torrserver -p 8090 -d /data & PORT=10000 TORRSERVER_URL=http://127.0.0.1:8090 npm start"
