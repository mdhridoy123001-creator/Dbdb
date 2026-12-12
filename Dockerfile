FROM python:3.11-slim

WORKDIR /app

COPY JXE_GLORY_V3.2.zip /tmp/app.zip

RUN python -c "import zipfile; zipfile.ZipFile('/tmp/app.zip').extractall('/app')"

RUN pip install --no-cache-dir -r requirements.txt

CMD ["python", "app.py"]
