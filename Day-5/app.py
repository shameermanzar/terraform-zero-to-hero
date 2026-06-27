import logging
import sys

from flask import Flask, jsonify

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s",
    stream=sys.stdout,
)
logger = logging.getLogger(__name__)

app = Flask(__name__)


@app.route("/")
def hello():
    return "Hello, Terraform!"


@app.errorhandler(404)
def not_found(e):
    return jsonify(error="Not found"), 404


@app.errorhandler(500)
def internal_error(e):
    logger.error("Internal server error: %s", e)
    return jsonify(error="Internal server error"), 500


if __name__ == "__main__":
    try:
        app.run(host="0.0.0.0", port=80)
    except PermissionError:
        logger.error("Permission denied: port 80 requires root. Try running with sudo.")
        sys.exit(1)
    except OSError as e:
        logger.error("Failed to bind to port 80: %s", e)
        sys.exit(1)
