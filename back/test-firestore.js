const admin = require("firebase-admin");
const serviceAccount = require("./serviceAccountKey.json");

admin.initializeApp({
    credential: admin.credential.cert(serviceAccount)
});

const db = admin.firestore();

async function testConnection() {
    try {
        console.log("Testing Firestore connection...");
        const snapshot = await db.collection("users").limit(1).get();
        console.log("Success! Firestore connection established.");
        console.log("Number of users found:", snapshot.size);
        process.exit(0);
    } catch (error) {
        console.error("Firestore Error:", error);
        process.exit(1);
    }
}

testConnection();
