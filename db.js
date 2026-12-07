import dotenv from "dotenv";
dotenv.config({ path: "./backend/.env" });
import pg from "pg";
const { Pool } = pg;

const connectionString = process.env.CONNECT_STRING;
const pool = new Pool({connectionString});

export const query = async function(text, params) {
    try {
        const result = await pool.query(text, params);
        console.log("PostgreSQL responded!");
        return result;
    } catch (error) {
        console.error("PostgreSQL error:", error);
        throw error;
    }
}