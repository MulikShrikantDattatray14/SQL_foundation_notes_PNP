# Chapter 15 — Flashcards

<details><summary>1. Storage classes for SQLite dates?</summary>

TEXT, INTEGER Unix seconds, REAL Julian days.

</details>

<details><summary>2. Does SQLite have a dedicated DATE storage class?</summary>

No.

</details>

<details><summary>3. DATE output type?</summary>

TEXT.

</details>

<details><summary>4. STRFTIME output type?</summary>

TEXT.

</details>

<details><summary>5. %m versus %M?</summary>

Month versus minute.

</details>

<details><summary>6. %Y-%m purpose?</summary>

Year-month key across years.

</details>

<details><summary>7. %w Sunday value?</summary>

0.

</details>

<details><summary>8. %W same as ISO week?</summary>

No.

</details>

<details><summary>9. ISO week-year/week specifiers?</summary>

%G and %V, SQLite 3.46+.

</details>

<details><summary>10. UTC current timestamp?</summary>

CURRENT_TIMESTAMP or DATETIME('now').

</details>

<details><summary>11. Does localtime use customer timezone?</summary>

No, host timezone.

</details>

<details><summary>12. Unix seconds conversion?</summary>

DATETIME(value,'unixepoch').

</details>

<details><summary>13. Unix milliseconds conversion?</summary>

Divide by 1000.0 then unixepoch.

</details>

<details><summary>14. Add seven days?</summary>

DATE(d,'+7 days').

</details>

<details><summary>15. Modifier order?</summary>

Left to right.

</details>

<details><summary>16. Jan 31 2024 +1 month default?</summary>

March 2 2024.

</details>

<details><summary>17. Floor modifier result?</summary>

February 29 2024 (3.46+).

</details>

<details><summary>18. Elapsed days?</summary>

JULIANDAY(end)-JULIANDAY(start).

</details>

<details><summary>19. Elapsed seconds?</summary>

UNIXEPOCH(end)-UNIXEPOCH(start).

</details>

<details><summary>20. Elapsed hours?</summary>

Seconds divided by 3600.0.

</details>

<details><summary>21. TIMEDIFF numeric duration?</summary>

No, calendar interval text.

</details>

<details><summary>22. First day of month?</summary>

DATE(d,'start of month').

</details>

<details><summary>23. Last day of month?</summary>

DATE(d,'start of month','+1 month','-1 day').

</details>

<details><summary>24. First day of year?</summary>

DATE(d,'start of year').

</details>

<details><summary>25. Monday offset from %w?</summary>

(weekday+6)%7 days backward.

</details>

<details><summary>26. Quarter number?</summary>

1+(month-1)/3 with integer division.

</details>

<details><summary>27. Half-open filter?</summary>

ts >= start AND ts &lt; end.

</details>

<details><summary>28. Why avoid BETWEEN date-only end?</summary>

Inclusive midnight can exclude later final-day events.

</details>

<details><summary>29. Half-open overlap predicate?</summary>

a.start &lt; b.end AND b.start &lt; a.end.

</details>

<details><summary>30. Date spine?</summary>

Continuous calendar sequence.

</details>

<details><summary>31. Recursive date spine termination?</summary>

Advance day and stop before end.

</details>

<details><summary>32. Dynamic anchor guard?</summary>

Non-NULL start/end and start&lt;=end.

</details>

<details><summary>33. Fill missing date rows?</summary>

Calendar LEFT JOIN daily aggregates.

</details>

<details><summary>34. When COALESCE to zero?</summary>

When absence means zero activity.

</details>

<details><summary>35. COUNT(*) after calendar LEFT JOIN?</summary>

Counts calendar rows even without matches.

</details>

<details><summary>36. Seven-day rolling frame on complete spine?</summary>

ROWS BETWEEN 6 PRECEDING AND CURRENT ROW.

</details>

<details><summary>37. Seven observed rows always seven days?</summary>

No.

</details>

<details><summary>38. Sparse date RANGE ordering?</summary>

JULIANDAY(day) RANGE BETWEEN 6 PRECEDING AND CURRENT ROW.

</details>

<details><summary>39. Numeric RANGE ordering restriction?</summary>

One ORDER BY expression.

</details>

<details><summary>40. Why zero-filled AVG differs?</summary>

Includes inactive days in denominator.

</details>

<details><summary>41. When filter report date?</summary>

After window calculation if prior history needed.

</details>

<details><summary>42. MoM with missing months?</summary>

Join on previous calendar month or generate spine.

</details>

<details><summary>43. YoY calendar join?</summary>

DATE(month,'-1 year').

</details>

<details><summary>44. When LAG(12) valid for YoY?</summary>

Complete one-row-per-month series.

</details>

<details><summary>45. Growth formula?</summary>

100.0*(current-prev)/NULLIF(prev,0).

</details>

<details><summary>46. Zero baseline growth?</summary>

Undefined, return NULL unless policy differs.

</details>

<details><summary>47. DAU calculation?</summary>

COUNT(DISTINCT user_id) per reporting date.

</details>

<details><summary>48. Rolling unique users sum daily counts?</summary>

No, users may appear on multiple days.

</details>

<details><summary>49. SQLite COUNT(DISTINCT) OVER supported?</summary>

No.

</details>

<details><summary>50. Rolling unique users alternative?</summary>

Calendar range join and COUNT(DISTINCT).

</details>

<details><summary>51. Repeat purchase intervals?</summary>

LEAD timestamp per customer then date difference.

</details>

<details><summary>52. Last purchase next interval?</summary>

NULL.

</details>

<details><summary>53. Day-1 retention numerator?</summary>

Cohort users active on first day plus one.

</details>

<details><summary>54. Day-1 retention denominator?</summary>

Eligible cohort size.

</details>

<details><summary>55. Why exclude incomplete cohorts?</summary>

Follow-up may not yet be observed.

</details>

<details><summary>56. Missing date detection?</summary>

Calendar anti-join against activity.

</details>

<details><summary>57. Exact age via days/365?</summary>

No, use completed calendar years and birthday policy.

</details>

<details><summary>58. Does SQLite support IANA timezone rules?</summary>

Not built in.

</details>

<details><summary>59. Fixed IST offset?</summary>

+05:30, or +330 minutes from UTC.

</details>

<details><summary>60. Does offset conversion handle DST?</summary>

Fixed offsets do not.

</details>

<details><summary>61. Can invalid date strings normalize?</summary>

Some can; validate separately.

</details>

<details><summary>62. SQL Server DATEDIFF equals elapsed days?</summary>

Not necessarily; it counts specified boundaries.

</details>

<details><summary>63. Why use month anchors?</summary>

Avoid month-end arithmetic ambiguity.

</details>

<details><summary>64. Key interview checks?</summary>

Grain, timezone, calendar completeness, boundaries, NULL and ties.

</details>