import express from "express";
import cors from "cors";
import mysql from "mysql2";

const app = express();
const PORT = process?.env?.PORT || 3000;
app.use(express.json());

const db = await mysql.createConnection({
  host: "localhost",
  port: 3306,
  database: "programmes",
  user: "root",
  password: "",
});

app.get("/api/parties", (req, res) => {
  db.query("");
});

app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});
