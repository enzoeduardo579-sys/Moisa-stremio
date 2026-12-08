FROM ghcr.io/yourok/torrserver:latest

EXPOSE 10000

CMD ["torrserver", "-p", "10000", "-d", "/opt/ts"]
