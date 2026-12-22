from pathlib import Path
import pandas as pd

DATA_DIR = Path(__file__).resolve().parent
OUTPUT_DIR = DATA_DIR / "outputs"
OUTPUT_DIR.mkdir(exist_ok=True)

orders = pd.read_csv(DATA_DIR / "orders.csv", parse_dates=["order_date", "delivery_date"])
tickets = pd.read_csv(DATA_DIR / "support_tickets.csv", parse_dates=["created_date"])

# Basic validation
assert orders["order_id"].is_unique, "Duplicate order_id values found"
assert tickets["ticket_id"].is_unique, "Duplicate ticket_id values found"
assert set(tickets["order_id"]).issubset(set(orders["order_id"])), "Tickets reference unknown orders"
assert set(orders["order_status"].dropna().unique()).issubset({"Delivered", "Cancelled"})

# Derived fields. Missing actual delivery values belong to cancelled orders and are not imputed.
orders["week_start"] = orders["order_date"] - pd.to_timedelta(orders["order_date"].dt.weekday, unit="D")
orders["is_late"] = ((orders["order_status"] == "Delivered") &
                     (orders["actual_delivery_days"] > orders["promised_delivery_days"]))
orders["is_delivered"] = orders["order_status"].eq("Delivered")
orders["is_cancelled"] = orders["order_status"].eq("Cancelled")

# Overall KPI table
resolved = tickets.loc[tickets["ticket_status"].eq("Resolved"), "resolution_hours"]
kpis = pd.DataFrame([
    ("Total orders", len(orders)),
    ("Delivered orders", int(orders["is_delivered"].sum())),
    ("Cancelled orders", int(orders["is_cancelled"].sum())),
    ("Cancellation rate (%)", round(100 * orders["is_cancelled"].mean(), 2)),
    ("Late deliveries", int(orders["is_late"].sum())),
    ("Late delivery rate among delivered (%)", round(100 * orders.loc[orders.is_delivered, "is_late"].mean(), 2)),
    ("Average order value", round(orders["order_value"].mean(), 2)),
    ("Support tickets", len(tickets)),
    ("Ticket resolution rate (%)", round(100 * tickets["ticket_status"].eq("Resolved").mean(), 2)),
    ("Average resolution hours (resolved)", round(resolved.mean(), 2)),
], columns=["kpi", "value"])

weekly = orders.groupby("week_start").agg(
    total_orders=("order_id", "count"), delivered_orders=("is_delivered", "sum"),
    cancelled_orders=("is_cancelled", "sum"), average_order_value=("order_value", "mean"),
    late_deliveries=("is_late", "sum")
).reset_index()
weekly["cancellation_rate_pct"] = 100 * weekly.cancelled_orders / weekly.total_orders
weekly["late_delivery_rate_pct"] = 100 * weekly.late_deliveries / weekly.delivered_orders

regional = orders.groupby("region").agg(total_orders=("order_id", "count"),
    cancelled_orders=("is_cancelled", "sum"), delivered_orders=("is_delivered", "sum"),
    late_deliveries=("is_late", "sum"), gross_order_value=("order_value", "sum")).reset_index()
regional["cancellation_rate_pct"] = 100 * regional.cancelled_orders / regional.total_orders
regional["late_delivery_rate_pct"] = 100 * regional.late_deliveries / regional.delivered_orders

channel_category = orders.groupby(["sales_channel", "category"]).agg(
    orders=("order_id", "count"), gross_order_value=("order_value", "sum"),
    average_order_value=("order_value", "mean"), cancellations=("is_cancelled", "sum")).reset_index()
channel_category["cancellation_rate_pct"] = 100 * channel_category.cancellations / channel_category.orders

support = tickets.groupby("issue_type").agg(ticket_count=("ticket_id", "count"),
    resolved_tickets=("ticket_status", lambda s: s.eq("Resolved").sum()),
    avg_resolution_hours=("resolution_hours", "mean")).reset_index()

# Ticket-to-order linkage: one row per order prevents ticket joins from inflating order counts.
ticket_by_order = tickets.groupby("order_id").agg(ticket_count=("ticket_id", "nunique")).reset_index()
order_support = orders.merge(ticket_by_order, on="order_id", how="left")
order_support["ticket_count"] = order_support.ticket_count.fillna(0).astype(int)

for name, frame in {"kpi_summary":kpis, "weekly_kpis":weekly, "regional_analysis":regional,
                    "channel_category_analysis":channel_category, "support_analysis":support,
                    "order_support_analysis":order_support}.items():
    frame.to_csv(OUTPUT_DIR / f"{name}.csv", index=False)

print("DATA VALIDATION")
print(f"Orders: {len(orders):,} | unique IDs: {orders.order_id.nunique():,}")
print(f"Tickets: {len(tickets):,} | unique IDs: {tickets.ticket_id.nunique():,}")
print("Missing actual_delivery_days:", int(orders.actual_delivery_days.isna().sum()), "(cancelled orders; retained as missing)")
print("Missing resolution_hours:", int(tickets.resolution_hours.isna().sum()), "(unresolved tickets; retained as missing)")
print("\nOVERALL KPIs\n", kpis.to_string(index=False))
print("\nREGIONAL ANALYSIS\n", regional.round(2).to_string(index=False))
print("\nSUPPORT ANALYSIS\n", support.round(2).to_string(index=False))
print(f"\nWrote {len(list(OUTPUT_DIR.glob('*.csv')))} analysis tables to {OUTPUT_DIR}")
