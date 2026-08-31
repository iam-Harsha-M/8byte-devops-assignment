from flask import Flask, jsonify
from prometheus_client import Counter, Histogram, generate_latest, CONTENT_TYPE_LATEST
import time

app = Flask(__name__)
REQUESTS = Counter("http_requests_total", "Total HTTP requests", ["method", "endpoint", "status"])
LATENCY = Histogram("http_request_duration_seconds", "HTTP request latency", ["endpoint"])

@app.route("/")
def index():
    start = time.time()
    response = jsonify(message="8Byte DevOps assignment is running")
    REQUESTS.labels("GET", "/", "200").inc()
    LATENCY.labels("/").observe(time.time() - start)
    return response

@app.route("/health")
def health():
    return jsonify(status="healthy"), 200

@app.route("/metrics")
def metrics():
    return generate_latest(), 200, {"Content-Type": CONTENT_TYPE_LATEST}

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
