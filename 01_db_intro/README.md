# 🌐 Databases & the Cloud

---

## 📜 INTRO Context

- The **internet's physical infrastructure**—like undersea cables and datacenters—reminds us that “the cloud” is grounded in very **real, physical locations**. 🌍⚙️
- This historical background helps frame **databases** as **"mystical places"** where vast amounts of human knowledge are stored, organized, and accessed invisibly. 🧙‍♂️🗃️
- Think of how **military bunkers** or **server farms** evoke secrecy, security, and control. It sets the tone for understanding the **critical role of databases** in our digital world.

---

## 🗄️ INTRO to Databases

### 🧱 Warm-Up: Submarine Bunker

- **Activity**: Read a short article/story (~10–15 min) about an **underwater or underground data center**.


---

## ☁️ Cloud & Cloud Service Providers (CSPs)

- **The Cloud** is not a vaporous concept — it refers to **remote servers accessed over the internet** that store, manage, and process data. 🌫️➡️📡
- **Cloud Service Providers (CSPs)** include:
  - **Amazon Web Services (AWS)** 🦙
  - **Microsoft Azure** 🪟
  - **Google Cloud Platform (GCP)** 🔍☁️
- CSPs offer:
  - Storage 🗄️
  - Compute power ⚙️
  - Database services 📊
  - Application hosting 🧑‍💻

---

## 🗃️ Cloud Databases

- A **cloud database** is a database that runs on a **cloud computing platform**, either public, private, or hybrid.
- **Key advantages**:
  - **Scalability** 📈
  - **Accessibility** 🌍
  - **Reduced maintenance** 🔧
- **Examples**:
  - Amazon RDS (Relational DB)
  - Google Firebase (NoSQL)

---

## 📚 Types of Databases

### 1. **Relational (SQL)** 🧩
- Structured tables: rows + columns
- Uses **SQL** to query and manipulate data
- Fixed **schema**
- Examples: MySQL, PostgreSQL, Oracle

### 2. **NoSQL** 🔀
- Flexible or schema-less structure
- Major types:
  - **Document-based** (e.g., MongoDB) 📝
  - **Key-Value** (e.g., Redis) 🔑
  - **Columnar** (e.g., Cassandra) 📊
  - **Graph** (e.g., Neo4j) 🔗

---

## 🔐 Managing & Accessing Relational Databases

### 💡 RDBMS
- Manages relational DBs
- Handles storage, retrieval, and updates
- Examples: MySQL, PostgreSQL, SQL Server

### 🖥️ Server
- The machine hosting the DB (can be cloud or on-prem)

### 🔌 Port
- The "doorway" to the DB over a network
  - MySQL → 3306
  - PostgreSQL → 5432
  - SQL Server → 1433

### 👤💻 Client
- Interface or tool to interact with the DB
- Examples: DBeaver, pgAdmin, SQL Workbench

---

## 🧠 DB vs. DW vs. DL

| Feature       | 🗄️ **Database (DB)**         | 🏢 **Data Warehouse (DW)**     | 🌊 **Data Lake (DL)**           |
|--------------|-------------------------------|-------------------------------|-------------------------------|
| Purpose       | Real-time transactions         | Analytical processing         | Raw data storage              |
| Structure     | Structured (tables)            | Structured, optimized         | Unstructured + structured     |
| Example Use   | Inventory, login systems       | BI, reporting, dashboards     | AI/ML, sensor, clickstream    |
| Data Type     | Operational data               | Historical data               | Any format, raw               |

- **Database** → Day-to-day use (apps, services)
- **Data Warehouse** → Long-term, cleaned data for reporting
- **Data Lake** → Store everything now, decide later

---
