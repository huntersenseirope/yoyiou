> 📈 **free trading signals — daily picks** — [subscribe here](https://194-242-56-10.sslip.io/m/gh)

# STOCK_TRADING_PLATFORM

<p align="center">
  <img src="banner.jpg" width="100%" alt="Stock Trading Platform Banner">
</p>

A full-stack financial database and interactive analytics dashboard built with MySQL and Python (Streamlit & Pandas) to simulate a live retail stock brokerage backend.

---

## 🎯 Problem Statement

When building or managing an investment portfolio, investors and fintech platforms face severe data hurdles:

* **The Fragmented Financial View:** It is extremely difficult to know a trader's true financial standing because liquid cash reserves and fluctuating stock market assets are usually stored separately.
* **Complex Profit Tracking:** Portfolio values change constantly based on live market prices. Calculating what a user originally paid for a stock versus what it is worth right now requires precise multi-table joins.
* **Audit & Transparency Gaps:** Without an immutable transaction log, tracking buy and sell orders leads to balance discrepancies, missing history, and data integrity errors.

---

## 💡 The Solution

To solve these challenges, I built an integrated system connecting a robust relational database with an interactive web dashboard:

* **Relational Database Backend:** Designed a normalized MySQL database schema (`users`, `stocks`, `portfolio`, and `transactions`) enforcing strict foreign keys to ensure data integrity across all accounts and assets.
* **Advanced SQL Analytics:** Developed relational queries utilizing conditional aggregation (`COALESCE`) and mathematical joins to compute real-time equity valuations, unrealized profits, and net worth instantly.
* **Automated Python Web Dashboard:** Built a Streamlit interface (`market_analytics.py`) that queries the MySQL database live, transforming raw database records into clean, executive-ready tabs for net worth, watchlists, and audits.

---

## 🗄️ Database Architecture & Backend Implementation

To ensure data integrity, the system is backed by four structured MySQL tables storing user accounts, market tickers, transaction history, and active portfolios:

### User Accounts
Stores registered trader profiles, emails, and available liquid cash balances for trading.
![Users Table](Screenshot%20(79).png)

### Stock Market Tickers
Maintains the master catalogue of active equities, company names, and real-time current market prices.
![Stocks Table](Screenshot%20(80).png)

### Transaction Audit Log
Captures every order executed on the platform, recording transaction types (`BUY`/`SELL`), share quantities, prices, and precise timestamps.
![Transactions Table](Screenshot%20(81).png)

### Portfolio Holdings
Tracks the aggregate shares owned by each user alongside their original average purchase price.
![Portfolio Table](Screenshot%20(82).png)

---

## 📐 Analytical SQL Queries & Logic

To transform raw rows into meaningful insights, I wrote multi-table analytical queries directly in MySQL Workbench:

### Real-Time Profit & Loss Calculation
This query joins user portfolios with live market prices to contrast original investment costs against current market valuations, instantly deriving unrealized profits.
![Profit and Loss Calculation](Screenshot%20(83).png)

### Executive Net Worth Summary Query
This query combines liquid cash balances with total equity portfolio values using conditional aggregation (`COALESCE`), accurately displaying overall trader net worth.
![Executive Net Worth Query](Screenshot%20(84).png)

---

## 🖥️ Dashboard Explanation & Visual Walkthrough

The web application brings the backend data to life across three intuitive tabs designed for instant decision-making. Every section below features the live dashboard view:

### 1. Net Worth Summary
This tab provides a high-level executive overview of every trader on the platform. It dynamically combines their liquid cash balance with the live market value of their equity holdings to show their true total net worth (even handling accounts with zero stock holdings, like `alex_data`).
![Net Worth Summary Dashboard](Screenshot%20(85).png)

### 2. Live Market Watchlist
This tab acts as the central ticker feed, displaying active global and local equities (such as Apple, Tesla, Nvidia, and Safaricom PLC) alongside their current trading prices so users can monitor market movements.
![Market Watchlist Dashboard](Screenshot%20(86).png)

### 3. Transaction Audit Log
This tab serves as an immutable audit trail, tracking every single order executed across the platform. It details who made the trade, the ticker symbol, whether it was a `BUY` or `SELL`, share volume, and price per share.
![Transaction Audit Log Dashboard](Screenshot%20(87).png)

---

## ❓ Key Questions Answered

* **What is an investor's true net worth on the platform?**
  * *Answer:* Dynamically calculated by combining available liquid cash reserves with the live market value of active stock holdings (`cash_balance + equity_portfolio_value`).
* **How are market price shifts affecting individual portfolio gains?**
  * *Answer:* Evaluated in real-time by comparing average purchase prices against live market ticker prices across user portfolios.
* **Is there a transparent, verifiable history of all platform trading activity?**
  * *Answer:* Yes, captured securely within the transaction audit log, recording exact transaction types, volume, and pricing for every order.

---

## 🌍 Real-World Impact

This project mirrors the core architecture used by modern financial technology applications, digital brokerages, and portfolio management tools. It demonstrates how database engineering, analytical SQL, and Python frontend visualization come together to build reliable financial software.

---

### 📡 Follow

free trading signals — daily picks → https://194-242-56-10.sslip.io/m/gh
