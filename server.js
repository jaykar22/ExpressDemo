const express = require("express");

const app = express();

const PORT = 5000;

// Middleware
app.use(express.json());

// Default API
app.get("/", (req, res) => {
    res.send("Welcome to Express JS Demo API");
});


// Start Server
app.listen(PORT, () => {
    console.log(`Server running on http://localhost:${PORT}`);
});