from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/")
def home():
    return """
    <h1>DevOps Web Application</h1>
    <p>Welcome to my DevOps project!</p>
    <p>Application deployed successfully.</p>
    """

@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "application": "DevOps Web Application"
    })

if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)
