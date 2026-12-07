//db structure (converted to mongo-like format for ease of reading)
/*
    {
        username: VARCHAR(20) PRIMARY KEY,
        pass: TEXT NOT NULL //now hashed,
        email: VARCHAR(254) UNIQUE NOT NULL,
        pomodoro_timers: JSONB NOT NULL {[
            {chain: {__type: INTEGER[] NOT NULL, __duration: INTEGER[] NOT NULL}, names: TEXT[] NOT NULL} //names has 4 strings: timer's name, focus mode name, short break name, long break name
        ]},
        tasks: JSONB NOT NULL {[
            {name: TEXT NOT NULL, attributes: INTEGER[] NOT NULL} //attributes contains these following values in order: priority (1=high,2=medium,3=low), difficulty (1=easy,2=medium,3=hard), date (stored in days after Jan 1'st 2027)
        ]}
        settings: INTEGER[] NOT NULL
    }
*/


import bcrypt from "bcrypt";

import jwt from "jsonwebtoken";

import cors from "cors";
const frontend = "http://127.0.0.1:3000";

import express from "express";
const app = express();

import { query } from "./db.js"; //Postgresql

function authenticateToken(req, res, next) { //AI Generated helper function to authenticate JWT token. Treat this function as middleware
    const authHeader = req.headers["authorization"];
    const token = authHeader && authHeader.split(" ")[1];
    if (!token) {
        req.account.username = "pomodoro_guest";
        return res.status(401).json({
            success: false,
            error: "Missing authentication token"
        });
    }
    jwt.verify(
        token,
        process.env.JWT_SECRET,
        {
            algorithms: ["HS256"],
            issuer: "backend",
            audience: "frontend"
        },
        (err, decoded) => {
            if (err) {
                return res.status(403).json({
                    success: false,
                    error: "Invalid or expired token"
                });
            }
            req.account = decoded;
            next();
        }
    );
}

app.use(cors({origin: frontend, credentials: true}));
app.use(express.json());

//Implement password security at some point
app.post("/login", async function(req,res) {
    try {
        console.log("request received "+JSON.stringify(req.body));
        const username = req.body.username;
        const password = req.body.password;
        const account = await query("SELECT * FROM accounts WHERE username=$1",[username]);
        console.log(account.rows);
        if(account.rows.length > 0) {
            if(!(await bcrypt.compare(password,account.rows[0].pass))) {
                return res.json({success: false});
            }
            if(username==="pomodoro_guest") {return res.json({success: true});}
            const token = jwt.sign(
                {username: account.rows[0].username},
                process.env.JWT_SECRET,
                {algorithm: "HS256", expiresIn: "1h", issuer: "backend", audience: "frontend"}
            );
            res.json({success: true, token: token, account: {username: username, timers: account.rows[0].pomodoro_timers, tasks: account.rows[0].tasks, settings: account.rows[0].settings}});
        } else {
            res.json({success: false});
        }
    } catch(e) {
        res.status(500).json({success: false, error: e.message});
    }
});

//Deprecated. Fix later
app.post("/logout",async function(req,res) {
    try {
        res.json({success: true});
    } catch(e) {
        res.status(500).json({success: false, error: e.message});
    }
});

app.post("/save_settings",authenticateToken,async function(req,res) { 
    try {
        await query("UPDATE accounts SET settings=$1 WHERE username=$2",[req.body.settings,req.account.username]);
        res.json({success: true});
    } catch(e) {
        console.log(e.message);
        res.status(500).json({success: false, error: e.message});
    }
});

app.post("/save_tasks",authenticateToken,async function(req,res) {
    try {
        await query("UPDATE accounts SET tasks=$1 WHERE username=$2",[JSON.stringify(req.body.tasks),req.account.username]);
        res.json({sucess: true});
    } catch(e) {
        console.log(e.message);
        res.status(500).json({success: false, error: e.message});
    }
});

app.post("/save_timers",authenticateToken,async function(req,res) {
    try {
        await query("UPDATE accounts SET pomodoro_timers=$1 WHERE username=$2",[JSON.stringify(req.body.timers),req.account.username]);
        res.json({success: true});
    } catch(e) {
        console.log(e.message);
        res.status(500).json({success: false, error: e.message});
    }
});

app.get("/account",authenticateToken,async function(req,res) { 
    try {
        const account = await query("SELECT username,pomodoro_timers,tasks,settings FROM accounts WHERE username=$1",[req.account.username]);
        if(account.rows.length===0) {throw new Error("Account not found");}
        res.json({success: true, account: {username: req.account.username, timers: account.rows[0].pomodoro_timers, tasks: account.rows[0].tasks, settings: account.rows[0].settings}});
    } catch(e) {
        console.log(e.message);
        res.status(500).json({success: false, error: e.message});
    }
});

app.listen(8080);
