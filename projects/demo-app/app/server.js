// ====== IMPORTS ======
const express = require("express");
const path = require("path");
const fs = require("fs");
const bodyParser = require("body-parser");
const { MongoClient } = require("mongodb");

// ====== APP CONFIG ======
const app = express();
const PORT = 3002;
const mongoUrl = process.env.MONGO_URL || "mongodb://admin:password@127.0.0.1:27017/?authSource=admin";
const dbName = "user-account";

let db; // Will hold our database connection

app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// ====== MONGO CONNECTION (with retry logic) ======
async function connectToMongo(retries = 10, delay = 5000) {
  while (retries > 0) {
    try {
      console.log(`🔄 Attempting MongoDB connection... (${11 - retries}/10)`);
      const client = new MongoClient(mongoUrl, {
        useNewUrlParser: true,
        useUnifiedTopology: true,
      });
      await client.connect();
      db = client.db(dbName);
      console.log("✅ Connected to MongoDB successfully");
      return;
    } catch (err) {
      console.error(`❌ MongoDB connection failed: ${err.message}`);
      retries -= 1;
      if (retries === 0) {
        console.error("🚨 Could not connect to MongoDB after multiple attempts. Exiting...");
        process.exit(1);
      }
      console.log(`⏳ Retrying in ${delay / 1000} seconds...`);
      await new Promise((res) => setTimeout(res, delay));
    }
  }
}

// Start connecting in background
connectToMongo();

// ====== ROUTES ======

// Serve HTML
app.get("/", (req, res) => {
  res.sendFile(path.join(__dirname, "index.html"));
});

// Serve Profile Picture
app.get("/profile-picture", (req, res) => {
  const imgPath = path.join(__dirname, "profile-1.jpg");
  if (fs.existsSync(imgPath)) {
    const img = fs.readFileSync(imgPath);
    res.writeHead(200, { "Content-Type": "image/jpg" });
    res.end(img, "binary");
  } else {
    res.status(404).send("Image not found");
  }
});

// Fetch User Profile
app.get("/get-profile", async (req, res) => {
  try {
    if (!db) {
      console.warn("⚠️ MongoDB not connected — returning default user");
      return res.json({
        name: "Anna Smith",
        email: "anna.smith@example.com",
        interests: "coding",
      });
    }

    const user = await db.collection("users").findOne({ userid: 1 });

    if (!user) {
      console.warn("⚠️ No user found — returning default data");
      return res.json({
        name: "Anna Smith",
        email: "anna.smith@example.com",
        interests: "coding",
      });
    }

    res.json(user);
  } catch (err) {
    console.error("❌ Error fetching profile:", err.message);
    res.status(500).json({ error: "Failed to fetch profile" });
  }
});

// Update Profile
app.post("/update-profile", async (req, res) => {
  try {
    if (!db) return res.status(500).json({ error: "Database not connected" });

    const userObj = req.body;
    userObj.userid = 1;

    await db.collection("users").updateOne(
      { userid: 1 },
      { $set: userObj },
      { upsert: true }
    );

    res.json(userObj);
  } catch (err) {
    console.error("❌ Error updating profile:", err.message);
    res.status(500).json({ error: "Update failed" });
  }
});

// ====== START SERVER ======
app.listen(PORT, () => {
  console.log(`🚀 Server running at http://localhost:${PORT}`);
});
