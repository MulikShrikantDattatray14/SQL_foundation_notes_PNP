# Chapter 14 — Mastery checklist

Mark only after explaining and solving independently.

## Navigation

- [ ] What does LAG retrieve?
- [ ] What does LEAD retrieve?
- [ ] Default offset?
- [ ] Default fallback?
- [ ] What does offset zero retrieve?
- [ ] Can navigation cross partitions?
- [ ] Does default 0 replace a NULL in an existing target row?
- [ ] What can replace either kind of NULL?
- [ ] Does LAG guarantee previous calendar month?
- [ ] How to resolve timestamp ties?
- [ ] Do LAG and LEAD respect frame boundaries in SQLite?
- [ ] Does SQLite support IGNORE NULLS?
- [ ] What does reversing ORDER BY change?
- [ ] Why filter after navigation?

## Value functions

- [ ] What does FIRST_VALUE retrieve?
- [ ] What does LAST_VALUE retrieve?
- [ ] What does NTH_VALUE retrieve?
- [ ] Is NTH_VALUE zero-based?
- [ ] What if N exceeds frame size?
- [ ] What if a value function's frame is empty?
- [ ] What is the default ordered frame?
- [ ] Why does default LAST_VALUE often return current value?
- [ ] How to return final partition value?
- [ ] Alternative to full-frame LAST_VALUE?
- [ ] Is FIRST_VALUE equivalent to MIN?
- [ ] Does FIRST_VALUE change in sliding frames?
- [ ] Is NTH_VALUE a distinct-value rank?
- [ ] Which function finds nth distinct rank?
- [ ] What three specialized functions respect frames?

## Distribution

- [ ] What does NTILE(k) do?
- [ ] Ten rows, four buckets: sizes?
- [ ] Eleven rows, four buckets: sizes?
- [ ] Which buckets receive remainder rows?
- [ ] Can NTILE split equal values?
- [ ] What if buckets exceed rows?
- [ ] Does NTILE balance total spending amounts?
- [ ] What is PERCENT_RANK formula?
- [ ] Single-row PERCENT_RANK?
- [ ] Can maximum PERCENT_RANK be less than 1?
- [ ] All equal PERCENT_RANK?
- [ ] What is CUME_DIST formula?
- [ ] Single-row CUME_DIST?
- [ ] All equal CUME_DIST?
- [ ] Can CUME_DIST equal zero on an existing row?
- [ ] Does last peer group always have CUME_DIST 1?
- [ ] What does CUME_DIST mean with ascending non-NULL salaries?
- [ ] What does CUME_DIST mean with descending non-NULL salaries?
- [ ] Should unique ID be added to PERCENT_RANK to preserve salary ties?
- [ ] Are NULL salaries automatically ignored?
- [ ] How to calculate a discrete p80?
- [ ] Is NTILE(4) exactly 25% per bucket?

## Interview patterns

- [ ] What is absolute change?
- [ ] What is growth percentage?
- [ ] Why use 100.0?
- [ ] Why use NULLIF(previous,0)?
- [ ] Growth from 10000 to 12000?
- [ ] Growth from 12000 to 9000?
- [ ] How to compare sparse month data?
- [ ] When does LAG(revenue,12) mean same month last year?
- [ ] How to find purchases larger than previous purchase?
- [ ] How to calculate days until next purchase?
- [ ] Why is final purchase interval NULL?
- [ ] What is a named window?
- [ ] Can window functions be used directly in SQLite WHERE?
- [ ] Does SQLite support QUALIFY?
- [ ] How to retrieve previous non-NULL record?
- [ ] Why MAX(sequence), not MAX(amount)?
- [ ] How to adapt previous non-NULL to forward fill?
- [ ] What if previous non-NULL analysis spans customers?
- [ ] What is the final window interview decision process?
