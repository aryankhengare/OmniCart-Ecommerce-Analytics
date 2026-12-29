# OmniCart Commerce Pvt. Ltd. — 100K Orders Dataset

**Dataset type:** Synthetic practice data. It does not represent a real company or real customers.  
**File:** `omnicart_orders_raw.csv`  
**Rows:** 100,200 (100,000 generated order-line records + 200 exact duplicate rows)  
**Grain:** One row represents one order line / product purchase record. `order_id` is unique in the generated base data, but duplicate rows have been deliberately added.

## Columns

| Column | Meaning |
|---|---|
| order_id | Unique order identifier in the generated base data |
| order_date | Date the order was placed |
| customer_id | Customer identifier |
| customer_segment | New, Regular, Premium, At Risk |
| signup_date | Customer registration date |
| city, state | Customer/order location |
| sales_channel | Website, Mobile App, Marketplace, Store |
| product_id | Product identifier |
| product_category | Product category |
| brand | Product brand |
| quantity | Units purchased |
| unit_price | Selling price per unit before discount (INR) |
| discount_pct | Discount as decimal, e.g. 0.15 = 15% |
| gross_sales | unit_price × quantity |
| net_sales | gross_sales × (1 - discount_pct) |
| unit_cost | Estimated cost per unit (INR) |
| profit | net_sales - (unit_cost × quantity) |
| shipping_fee | Shipping fee charged (INR) |
| payment_method | Payment method |
| payment_status | Success, Failed, Pending |
| order_status | Delivered, Shipped, Cancelled, Returned |
| delivery_date | Recorded delivery date |
| return_reason | Reason for return; blank for non-returned orders |
| refund_amount | Refund amount (INR); zero for non-returned orders |

## Deliberately introduced data-quality issues

- 200 exact duplicate rows.
- Missing values in city, signup_date, brand, and customer_segment.
- Invalid date strings in order_date and delivery_date.
- Zero quantities.
- Discount percentages outside the allowed 0–1 range.
- Inconsistent city capitalization and order_status whitespace/casing.

## Important business rules for analysis

1. Treat `discount_pct` as a decimal fraction between 0 and 1 inclusive.
2. A valid order line must have quantity > 0, unit_price > 0, and a valid order date.
3. Exclude Cancelled orders from realized sales KPIs. Report Returned orders separately and do not silently treat their gross/net sales as retained revenue.
4. Calculate realized sales using the agreed return/refund treatment and document the definition in your report.
5. `profit` is a supplied field for validation; independently recalculate it from net_sales and unit_cost × quantity.
6. Keep the raw CSV unchanged. Perform cleaning in a separate output file and record every issue and treatment.
7. All monetary values are in Indian Rupees (INR).

## Scope limitation

This is a single-table starter dataset, not a normalized multi-table warehouse. It is suitable for Pandas cleaning, SQL querying, data-quality analysis, and a Power BI starter/portfolio dashboard. For advanced relational SQL and star-schema modelling, this can later be expanded into separate customer, product, order, payment, return, and shipment tables.
