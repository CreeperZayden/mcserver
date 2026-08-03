from flask import Flask, request
import subprocess

app = Flask(__name__)

console = subprocess.Popen(
    ["tail", "-f", "logs/latest.log"],
    stdout=subprocess.PIPE,
    text=True
)

@app.route("/")
def home():
    return """
    <h1>Minecraft Console</h1>
    <form method="POST" action="/cmd">
    <input name="command" placeholder="Command">
    <button>Send</button>
    </form>
    """

@app.route("/cmd", methods=["POST"])
def cmd():
    command = request.form["command"]
    with open("command.txt", "w") as f:
        f.write(command)
    return "Sent: " + command

app.run(host="0.0.0.0", port=10000)
