FROM python:3.12-slim
WORKDIR /app
COPY server.py index.html ./
# MOMENT_IP: the BeoSound Moment on the local network; PORT: the web page
ENV MOMENT_IP=192.168.1.76 PORT=8765 PYTHONUNBUFFERED=1
EXPOSE 8765
USER nobody
HEALTHCHECK --interval=30s --timeout=3s CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8765/', timeout=2)"
CMD ["python", "server.py"]
