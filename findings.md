# Findings: Olist delivery performance and customer reviews

## Question
Where and when do deliveries run late, and do late deliveries hurt customer reviews?

## Summary
Olist's delivery estimates are padded: orders arrive in 12.6 days on average against 23.7 days promised, so only about 8% of orders arrive late. Those late orders average a review score of 2.57 against 4.29 for on-time ones, about 1.7 points lower. The damage is worst when the wait is also long (79% of late orders took over 21 days). Lateness is concentrated by region: MA (19.7%), CE (15.3%), BA (14.0%) and RJ (13.5%) have the highest late rates, compared with about 6% in São Paulo. Delivery performance in those states should be investigated first.

## Broken promise vs long wait (Query 5)
| Wait | On-time review | Late review | Late orders |
|---|---|---|---|
| under 7 days | 4.42 | 4.29 | 224 |
| 7-14 days | 4.32 | 3.64 | 515 |
| 14-21 days | 4.18 | 3.36 | 840 |
| over 21 days | 3.92 | 2.30 | 6,082 |

Late orders score lower in every bucket, and the gap grows with the wait. Waiting alone costs a little (on-time scores slide from 4.42 to 3.92), but a broken promise costs much more.

## Limitations
- Data covers 2016 to 2018 only, so patterns may have changed.
- Lateness may travel with other problems (damaged or wrong items), so a lower score is not proof that lateness caused it.
- "Late, under 7 days" has only 224 orders, so treat that cell as noise.
- The state ranking is by late *rate*. A high rate in a small state (MA has 717 delivered orders) is not the same as the most late orders. Counting late orders per state would settle where to focus first.