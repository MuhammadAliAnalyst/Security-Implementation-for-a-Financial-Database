from faker import Faker
import pandas as pd
import random
import os

# ── SETUP ───────────────────────────────────────────────────────
fake = Faker()
Faker.seed(42)
random.seed(42)

# 👉 Existing Project 3 folder path (CHANGE if needed)
project_path = os.path.join(os.path.expanduser("~"), "Downloads", "Project_3")

print(f"📁 Saving files in: {project_path}")

# ── CUSTOMERS (10,000) ──────────────────────────────────────────
customers = []
for i in range(1, 10001):
    customers.append({
        "CustomerID": f"C{i:05d}",
        "Name": fake.name(),
        "SSN": fake.ssn()
    })

df_customers = pd.DataFrame(customers)
df_customers.to_csv(os.path.join(project_path, "customers.csv"), index=False)
print("✅ customers.csv created")

# ── ACCOUNTS (20,000) ───────────────────────────────────────────
account_types = ["Savings", "Checking", "Business", "Fixed Deposit"]

accounts = []
for i in range(1, 20001):
    accounts.append({
        "AccountID": f"A{i:06d}",
        "CustomerID": f"C{random.randint(1, 10000):05d}",
        "Balance": round(random.uniform(100, 100000), 2),
        "AccountType": random.choice(account_types)
    })

df_accounts = pd.DataFrame(accounts)
df_accounts.to_csv(os.path.join(project_path, "accounts.csv"), index=False)
print("✅ accounts.csv created")

# ── TRANSACTIONS (100,000) ──────────────────────────────────────
transactions = []
for i in range(1, 100001):
    transactions.append({
        "TransactionID": f"T{i:07d}",
        "AccountID": f"A{random.randint(1, 20000):06d}",
        "Amount": round(random.uniform(-5000, 5000), 2),
        "TransactionDate": fake.date_between(start_date="-2y", end_date="today")
    })

df_transactions = pd.DataFrame(transactions)
df_transactions.to_csv(os.path.join(project_path, "transactions.csv"), index=False)
print("✅ transactions.csv created")

print("\n🎯 Data successfully saved in existing Project_3 folder")