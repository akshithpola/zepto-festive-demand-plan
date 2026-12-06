# AI-Assisted Workflow Log

## 1. Project Title

Zepto Festive Demand Plan — SQL, Python & Spreadsheet Stocking-Risk Review

## 2. AI Tool Used

ChatGPT

## 3. Purpose of AI Usage

AI was used to assist with drafting the Context, Insight and Recommendation sections of the decision memo from previously verified analytical findings. AI was not used to recompute the supplied statistics during this drafting exercise.

## 4. Original Prompt

### Task

Draft the Context, Insight and Recommendation sections of a business decision memo for the Zepto Festive Demand Plan capstone project.

### Context

The audience is Zepto's category leads preparing for the four-week festive season covering weeks 89–92. All data is simulated for educational purposes.

Use the following verified analytical findings:

| Category | Planned weekly units | Committed weekly units | Gap |
|---|---:|---:|---:|
| Dry Fruits & Gifting | 5894 | 6090 | +196 |
| Pooja & Decor | 7356 | 7030 | -326 |
| Snacks & Beverages | 10116 | 10250 | +134 |
| Sweets & Mithai | 10290 | 9800 | -490 |
| Total | 33656 | 33170 | -486 |

Additional verified findings:

- Festive stock-out incidence: 22.50%.
- Regular stock-out incidence: 6.01%.
- Hold-back average gaps: Dry Fruits & Gifting -3.37%, Pooja & Decor -2.77%, Snacks & Beverages -1.15%, Sweets & Mithai +2.12%.
- Eight Focus-List SKUs were analysed.
- Three SKUs are Covered and five require top-up.
- Recommended weekly top-up: approximately 2117 units.
- Coverage threshold: 80%.
- Ghee 1 L cover probability: approximately 26%.
- Incense Sticks cover probability: approximately 47%.
- Dates 500 g cover probability: approximately 94%.
- Top-up needed SKUs: Kaju Katli 250 g, Cola 2 L, Diya Set (12 pcs), Incense Sticks (6 packs) and Ghee 1 L.
- Covered SKUs: Cashew Nuts 500 g, Potato Chips Family Pack and Dates 500 g.
- No SKU is marked Review by the shape_flag rule.
- All eight spreadsheet reconciliation checks match Part A.

### Constraints

- Use only the supplied verified findings.
- Perform writing only; do not recompute any statistics or generate additional numerical results.
- Do not invent facts.
- Use concise, professional business language.
- Keep the combined response within 210 words.

### Format

Return exactly three labelled sections:

1. Context
2. Insight
3. Recommendation

## 5. First-Draft Review and Prompt Improvements

| Issue | Actual problem identified in the first draft | Prompt change used to fix the problem |
|---|---|---|
| 1 | Category-level shortfalls and surpluses were reported without explicitly identifying planned weekly units as their benchmark. | Explicitly identify the benchmark of every comparison, particularly committed weekly units versus planned weekly units. |
| 2 | Recommendations did not include responsible owner roles or specific deadlines. | Ensure every recommendation starts with an action verb and includes an owner role and a due date before or during weeks 89–92. |
| 3 | Hold-back gaps were reported without explaining the limits of their interpretation. | Explain that the hold-back check supports the baseline method but does not establish festive forecasting accuracy. |
| 4 | The first draft stated that no SKU required shape-based review but did not explain that this does not prove normality. | State that no SKU was marked Review by the shape_flag rule, but clarify that this does not prove normality. |
| 5 | The causes of shortages and stock-outs were not explicitly identified as unknown. | State "cause unknown" wherever a cause is not supported by the data. |
| 6 | The recommended top-up was not explicitly described as the combined weekly quantity for the five at-risk SKUs. | Describe approximately 2117 units as the combined recommended weekly top-up for the five at-risk SKUs. |

## 6. Revised Prompt

Revise the previous Context, Insight and Recommendation sections using the original verified findings.

Apply the following additional constraints:

1. Explicitly identify the benchmark of every comparison, particularly committed weekly units versus planned weekly units.
2. Do not attribute stock-outs or shortages to suppliers, logistics or customer behaviour. State "cause unknown" wherever a cause is not supported by the data.
3. Explain that the hold-back check supports the baseline method but does not establish festive forecasting accuracy.
4. State that no SKU was marked Review by the shape_flag rule, but clarify that this does not prove normality.
5. Ensure every recommendation starts with an action verb and includes an owner role and a due date before or during weeks 89–92.
6. Describe approximately 2117 units as the combined recommended weekly top-up for the five at-risk SKUs.
7. Do not recalculate any numbers or introduce new findings.
8. Keep the combined three sections within 210 words.

Return only Context, Insight and Recommendation.

### Additional Revision Instructions

- Add **“Cause unknown”** after the discussion of category-level shortages.
- Replace “No SKU is flagged Review” with “No SKU was marked Review by the shape_flag rule.”
- Add “All eight spreadsheet reconciliation checks match Part A.”
- Use full SKU names in the recommendations to avoid ambiguity.

## 7. Validation Note

### Title

Validation of the Zepto Festive Demand Plan Decision Memo

### Sources

- 02_aggregation_joins.sql
- 03_ranking_windows.sql
- 04_plan.sql
- 05_holdback.sql
- sku_plan.csv
- focus_weeks.csv
- cross_check.py
- python_check_output.txt
- zepto_festive_statistics.xlsx

### AI Usage

ChatGPT assisted with drafting and revising the business narrative using verified analytical results supplied in the prompt. No additional statistics were calculated during the drafting exercise.

### AI-Assisted Validation

The memo was reviewed against the supplied verified findings:

| Validation item | Expected result |
|---|---|
| Planned weekly units | 33,656 |
| Committed weekly units | 33,170 |
| Weekly commitment gap | -486 units |
| Sweets & Mithai gap | -490 units |
| Pooja & Decor gap | -326 units |
| Festive stock-out incidence | 22.50% |
| Regular stock-out incidence | 6.01% |
| Hold-back gap range | -3.37% to +2.12% |
| Focus-List SKUs | 8 |
| Covered SKUs | 3 |
| Top-up needed SKUs | 5 |
| Combined recommended weekly top-up | Approximately 2,117 units |
| Coverage threshold | 80% |
| Ghee 1 L coverage probability | Approximately 26% |
| Incense Sticks coverage probability | Approximately 47% |
| SKUs marked Review | 0 |
| Spreadsheet reconciliation | All eight checks match Part A |

The narrative was also reviewed for comparison benchmarks, unsupported causal claims, action-oriented recommendations, owner roles, deadlines and analytical limitations.

### Manual Checks Actually Performed

The analytical findings supplied for drafting were identified as previously verified, including all eight spreadsheet reconciliation checks.

Direct inspection of the repository files and independent manual word-count verification were not performed by ChatGPT during this drafting exercise. The project author must confirm these checks before final submission.

### Changes Made

- Clarified that committed weekly units are compared against planned weekly units.
- Explicitly identified the causes of shortages and stock-outs as unknown.
- Clarified that the hold-back check supports the baseline method without establishing festive forecasting accuracy.
- Explained that the shape_flag rule does not prove normality.
- Identified approximately 2,117 units as the combined recommended weekly top-up for the five at-risk SKUs.
- Included full SKU names in the recommendations.
- Added proposed owner roles and deadlines for management actions.
- Included the result of all eight spreadsheet reconciliation checks.
- Retained the simulated-data disclaimer and analytical limitations.

### Analysis Limits

- The dataset is simulated.
- Stock-out sales may understate actual customer demand.
- Normality is assumed for coverage estimation and is not proven by the shape flag.
- Category-level uplift may conceal SKU-level differences.
- Historical hold-back performance does not guarantee future festive forecasting accuracy.
- Supplier capacity and stock-out causes are not established by the data.
- Recommended owner roles and deadlines are proposed management actions rather than verified operational facts.
