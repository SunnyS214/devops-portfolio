
const http = require("http");

const PORT = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
    res.setHeader("Content-Type", "application/json");

    if (req.url === "/health") {
        res.writeHead(200);
        res.end(JSON.stringify({
            status: "healthy",
            message: "Application is running"
        }));
        return;
    }

    res.writeHead(200);
    res.end(JSON.stringify({
        message: "Hello from DevOps CI/CD Project!",
        environment: process.env.NODE_ENV || "development"
    }));
});

server.listen(PORT, "0.0.0.0", () => {
    console.log(`Server running on port ${PORT}`);
});




