FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN python -m pip install --no-cache-dir -r requirements.txt

COPY pytest.ini .
COPY practice_api ./practice_api
COPY tests ./tests
RUN mkdir -p reports

CMD python -m uvicorn practice_api.stub_api:app --host 127.0.0.1 --port 8000 & \
    server_pid=$!; \
    trap 'kill "$server_pid" 2>/dev/null || true' EXIT; \
    attempt=0; \
    while [ "$attempt" -lt 30 ]; do \
        if python -c 'import urllib.request; urllib.request.urlopen("http://127.0.0.1:8000/", timeout=1)' >/dev/null 2>&1; then \
            pytest --html=reports/report.html --self-contained-html; \
            exit $?; \
        fi; \
        attempt=$((attempt + 1)); \
        sleep 1; \
    done; \
    echo 'NexaDesk Lite did not start in 30 seconds' >&2; \
    exit 1