
const http = require("http");
const getMessage = require("./message");

const server = http.createServer((req, res) => {
    res.writeHead(200, {
        "Content-Type": "text/plain"
    });

    res.end(getMessage());
});

server.listen(3000, () => {
    console.log("Server running on port 3000");
});
