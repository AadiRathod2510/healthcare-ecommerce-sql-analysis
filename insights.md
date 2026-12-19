# Insights

Business findings from the 19 queries in this project. Each finding has the result, what it means, and a suggested next step.

> **Note:** the data is simulated, so these are analytical conclusions for practice, not statements about the real company. Revenue always follows the project rules: `Delivered` orders, `Collected` lab bookings and `Completed` consultations.

## Top takeaways

1. **Pune's express delivery is the clearest operational problem**: 28.2% of orders are late vs 6–8% elsewhere.
2. **Revenue is growing steadily**, up about 59% from Jan 2025 to Oct 2026, with October 2026 the best month so far.
3. **A small group of customers drives most revenue**: the top 20% bring 54%.
4. **Cross-service customers are the most valuable**: those using all three services spend about 6× more than single-service ones.
5. **Not every gap is a real difference**: COD vs UPI/Card cancellations and channel repeat rates are too close to act on.

---

## 1. Revenue and growth

### Q1: October 2026 performance
- **Result:** 1,800 orders, of which 1,658 were delivered (92.1%). Delivered revenue was **₹1,897,452** and AOV was **₹1,144.42**.
- **So what:** About 8% of orders never become revenue, so cancellations and returns are worth tracking.

### Q14: Monthly revenue and growth
- **Result:** Revenue grew from ₹1,194,527 (Jan 2025) to ₹1,897,452 (Oct 2026), about **+59%**. October 2026 is the best month (**+14.7% MoM**, about +31% vs Oct 2025). September 2026 is the largest dip (**−6.0%**).
- **Pattern:** Jumps appear in June, October and December of 2025, and in June and October of 2026. This may be seasonal, but two years is too little data to be sure.
- **Suggested next step:** Investigate what caused the September 2026 dip before October's rebound.

### Q15: Regional revenue
- **Result:** In Oct 2026, **North** is the largest region (₹677K, 35.7%), followed by South (30.9%), West (24.6%), East (6.1%) and Central (2.7%). Final cumulative revenue across all five regions is ₹32.61 million.
- **So what:** North and South together bring about two-thirds of monthly revenue. East and Central are small.

### Q4: Fever & Cold sales, year over year
- **Result:** All five regions grew (Sep–Oct 2026 vs 2025). **North grew most (+98.5%**, ₹38,345 to ₹76,098); East grew least (+24.5%). Overall growth is about +58%.
- **Caveat:** Absolute amounts are small (₹168K across all regions in 2026), so percentage growth looks bigger than the rupee impact.

---

## 2. Delivery and operations

### Q3: Late express deliveries
- **Result:** **Pune: 28.2%** of express orders take over 60 minutes. The other nine express cities range from **6.1% (Kolkata) to 8.1% (Delhi)**.
- **Suggested next step:** Investigate Pune's capacity and delivery partners. This is the largest single operational gap in the data.

### Q9: Pune's slowest hour
- **Result:** Orders placed at **9 PM** average **58.5 minutes** (46 orders), very close to the 60-minute late cutoff.
- **Method note:** Only hours with at least 20 orders are considered. Hour 1 looked slower (60 minutes) but had just 4 orders.
- **Suggested next step:** Add delivery capacity in Pune's evening peak.

### Q6: Out-of-stock hotspots
- **Result:** Only **Delhi and Gurugram** have Fever & Cold products out of stock in at least 5 orders (Sep–Oct 2026). The same three products appear in both cities: **Hydrolyte ORS Powder (Orange), Koflin DX Syrup and Feverol 650 Tablet**. The worst case is Delhi's ORS powder (23 orders, 39 units).
- **Suggested next step:** Raise safety stock for these three products in the two cities.

---

## 3. Customers and retention

### Q18: Revenue concentration
- **Result:** Splitting customers into five equal groups by spend, the **top group brings 54.1% of revenue** and the top two bring 77.9%. The bottom group brings 1.95%.
- **Suggested next step:** Protect the top tier with loyalty offers, since losing a few of them has a large revenue impact.

### Q19: Using multiple services
- **Result:**

| Services used | Customers | Avg spend |
|---|---|---|
| 0 | 413 | ₹0 |
| 1 | 897 | ₹2,422 |
| 2 | 1,572 | ₹5,718 |
| 3 | 2,118 | ₹14,657 |

- **So what:** 42% of customers use all three services and spend about 6× more than single-service customers.
- **Caveat:** Total spend adds the three services together, so more services naturally means more spend. This shows association, not that cross-selling *causes* higher spend.
- **Suggested next step:** Target the 897 single-service customers with offers for a second service.

### Q16: Repeat purchase within 60 days
- **Result:** About **51%** of first-time buyers reorder within 60 days (2,054 of 4,005). Referral is highest (**53.2%**) and Corporate lowest (**50.1%**).
- **Caveat:** The gap between channels is only about 3 points, so it is not strong evidence that any channel is better.

### Q12: Lapsed Diabetes customers
- **Result:** **503 customers** bought Diabetes products in 3+ delivered orders but placed no order in October 2026.
- **Suggested next step:** Run a refill reminder for this list. Chronic-care customers are typically predictable and worth re-engaging.

### Q10: Best acquisition channel by AOV
- **Result:** **Corporate** has the highest average order value (**₹1,212.61**).
- **Suggested next step:** Consider growing corporate partnerships, while checking that volume is large enough to matter.

---

## 4. Products and pricing

### Q8: Generic substitution
- **Result:** Customers saved about **₹730.6K** by accepting generics. **Diabetes** saves the most (₹258,820; 17.8% of items switched). **Cardiac** has the highest switch rate (18.7%). Fever & Cold has the lowest (15.0%).
- **So what:** Switching is consistent at roughly 15–19% across categories, so Diabetes leads mainly because of higher prices and volume.

### Q2: City concentration
- **Result:** **Delhi (16.7%), Bengaluru (15.0%) and Mumbai (13.1%)** bring about 45% of all orders. The top 10 cities bring about 87%.
- **So what:** Demand is concentrated in a few metros, which makes them the right place to invest in speed.

### Q13: Payment mode and cancellations
- **Result:** COD cancels **4.62%** (277 of 5,991) vs **4.33%** for UPI and Card combined (947 of 21,880).
- **Caveat:** A statistical test shows this gap is not meaningful. Wallet orders show the highest rate overall (5.22%).
- **Suggested next step:** Don't change COD policy based on this alone.

---

## 5. Lab services and consultations

### Q11: Missed or rescheduled collections
- **Result:** Highest rates are **Malaria Antigen (16.3%)**, **Full Body Checkup Basic (16.0%)** and **PSA Total (14.1%)**.
- **So what:** Malaria Antigen has a high rate on low volume (252 bookings), while high-volume tests such as CBC lose more collections in absolute terms (158 of 1,353) despite a lower rate (11.7%).

### Q5: Fever Panel booking spikes
- **Result:** Four city-weeks grew over 50% week over week: **Delhi** (week of 14 Sep: 5 to 25), **Jaipur** (21 Sep: 3 to 17, and 28 Sep: 17 to 27) and **Lucknow** (5 Oct: 15 to 24).
- **Suggested next step:** Check whether these spikes align with local fever outbreaks, and make sure phlebotomist capacity can cover them.

### Q7: Phlebotomist performance
- **Result:** Top collectors per city are identified, with ties kept. For example, Delhi's **Isha Khan leads with 248 collections**, and two Delhi phlebotomists tie for second with 239.
- **Suggested next step:** Use the rankings to share best practices, and check workload balance rather than only counting volume.

### Q17: Consultations
- **Result:** 5,585 of 6,000 consultations were completed (93.1%), earning about **₹2.68 million**. **General Physician** brings the most (₹663,780, about 25%). **Paediatrics** has the lowest completion rate (89.8%). **Audio** consultations bring the most revenue (₹1,233,540, about 46%) ahead of Video; Chat is the smallest.
- **Suggested next step:** Look into why Paediatrics completion is lowest (for example no-shows).

---

## Limitations

- The dataset is simulated, so patterns reflect how it was generated.
- The period is 22 months, which limits conclusions about seasonality.
- Suggested actions are analyst recommendations and would need testing before use.
- Some gaps (Q13, Q16) are small and should not be treated as conclusive.