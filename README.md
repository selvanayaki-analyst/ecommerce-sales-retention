# E-commerce Sales and Retention Analysis (2024 to 2025)

A Power BI and SQL project on a sample e-commerce dataset, answering three business questions:

1. How did revenue change by category from 2024 to 2025?
2. Which order channels drove the change?
3. Do customers order again within 60 days, and does this differ by acquisition channel?

## Key results

- Net revenue grew **19.80%**, from 3.19M to 3.82M.
- **Electronics** was the only category to decline (down about 35K, -4.77%).
- **Home & Kitchen** (+47.15%) and **Beauty & Health** (+44.89%) grew fastest.

| Channel | 2025 net revenue | Growth vs 2024 |
|---|---|---|
| Mobile App | 1.84M | 17.17% |
| Website | 1.23M | 21.32% |
| Marketplace Partner | 0.75M | 24.10% |

Over half of Marketplace Partner's growth came from January. Without January in either year, its growth is about 12%.

| Acquisition channel | Eligible customers | Returned within 60 days | Repeat rate |
|---|---|---|---|
| Website | 92 | 58 | 63.04% |
| Mobile App | 153 | 92 | 60.13% |
| Marketplace Partner | 50 | 28 | 56.00% |
| **All** | **295** | **178** | **60.34%** |

## Recommendations

- Prioritise Mobile App and Website for the year-end season.
- Investigate Marketplace Partner's January spike and November dip before spending more there.
- Test a follow-up offer for Marketplace Partner customers who have not returned about 30 days after their first order, compared against a group with no offer. The group is small (50 customers), so the gap alone is not strong evidence.

## Dashboard

### Overview
![Overview page](screenshots/overview.png.png)

### Channels
![Channels page](screenshots/channels.png.png)

### Repeat customers
![Repeat customers page](screenshots/repeat_customers.png.png)

## Definitions

- **Net revenue:** Quantity x UnitPrice x (1 - DiscountPct / 100), Delivered orders only.
- **Acquisition channel:** channel of the customer's first Delivered order. If that day has orders from more than one channel, the lowest ChannelID is used.
- **60-day repeat rate:** share of customers with another Delivered order on a later day, within 60 days of the first.
- **Eligible customers:** only those with a full 60 days of follow-up in the data.

## Data model

Star schema: `Fact_Orders` with `Dim_Customer`, `Dim_Product`, `Dim_Channel` and a date table.

## Tools and files

- **Power BI (DAX):** `Ecommerce_Sales_Retention_V1.pbix`
- **MySQL:** scripts in `sql/`

## Validation

SQL results were compared with the Power BI dashboard. This found a two-customer difference in acquisition channel, caused by different tie-break rules for same-day orders, which was then fixed.
