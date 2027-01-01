Day 1 — Power BI Foundations
Goal
Understand the basic Power BI workflow and build a tiny first report while thinking like an analyst rather than memorizing buttons.
1. Power BI Mental Model
Raw Data → Clean/Transform → Model → Calculate → Visualize → Insight → Decision
Main Components
Component	Main Job
Power Query	Get, clean, and transform data
Data Model	Structure tables and define relationships
DAX	Create calculations and analytical logic
Report	Present and explore analysis using visuals, filters, slicers, etc.
Power BI is not just chart/dashboard software. The quality of the final report depends on the data preparation, model, calculations, validation, and business thinking behind it.

2. Dataset Used
Month	Product	Region	Quantity	Price
Jan	Shoes	North	10	5000
Jan	T-Shirt	South	20	2000
Feb	Shoes	South	15	5000
Feb	T-Shirt	North	25	2000
Mar	Shoes	North	12	5000
Mar	T-Shirt	South	30	2000
Grain
Grain = What exactly does one row represent?

In this dataset, one row represents a Product–Region–Month sales observation.

Do not answer only "one observation." Describe the business meaning of the row.
3. Data Types
Power BI needs to know what kind of data each column contains.
- Month → Text
- Product → Text
- Region → Text
- Quantity → Whole Number
- Price → Whole Number
Common types include Text, Whole Number, Decimal Number, Date, Date/Time, and True/False.

Important: Data can look correct while having the wrong data type. A numeric field imported as text can cause problems with calculations and aggregation.
4. First Calculation
We created a calculated column:
Revenue = Sales[Quantity] * Sales[Price]
This calculates revenue for each row.

Example:

10 × 5000 = 50,000
Calculated Column vs Measure
We only touched a calculated column today. Measures will be taught properly later. Do not treat them as the same thing.
5. Why Power BI Showed "Sum of Revenue"
When Revenue was placed in a visual and Product or Region was used as the category, Power BI automatically aggregated the numeric Revenue values.

Example for Shoes:
- Jan North → ₹50,000
- Feb South → ₹75,000
- Mar North → ₹60,000
Total Shoes Revenue = ₹185,000

T-Shirt:

Total T-Shirt Revenue = ₹150,000

Grand Total:

₹335,000

This is why the visual displayed Sum of Revenue even though we did not explicitly write SUM().
6. Grouping by Different Dimensions
The same Revenue values can answer different questions.
Revenue by Product
- Shoes → ₹185,000
- T-Shirt → ₹150,000
Revenue by Region
- North → ₹160,000
- South → ₹175,000
Both breakdowns give the same grand total:

₹335,000

This is also a useful validation check.

Conceptually, changing Product to Region changes how Revenue is grouped, not the underlying Revenue calculation.
7. Choosing Visuals Based on the Question
Bar/Column Chart
Good for comparing categories.

Question:
Which product generated more revenue?

A bar/column chart is a strong choice because comparing bar lengths is easy.
Line Chart
Good for trends over ordered periods.

Question:
How did revenue change month by month?

Use Month on the X-axis and Revenue on the Y-axis.
Pie/Donut Chart
Can be useful for a small number of categories when the question is about share of a whole.

Example:
What percentage of total revenue came from each product?

Do not choose a visual simply because it looks attractive.

Business Question → Appropriate Visual
8. Monthly Revenue
Manual validation:
- Jan: ₹90,000
- Feb: ₹125,000
- Mar: ₹120,000
Actual trend:

Jan ↑ Feb ↓ slightly in Mar
9. Month Sorting Problem
Our Month column contained text:

Jan, Feb, Mar

Power BI did not inherently know the chronological order and the chart displayed:

Feb → Mar → Jan

This was dangerous because the values were correct but the visual could communicate a misleading trend.
Solution
Create a helper field:
- Jan → 1
- Feb → 2
- Mar → 3
We created MonthNumber in Power Query using a Conditional Column and then used:

Month → Sort by Column → MonthNumber

For real projects, proper Date/Calendar tables will be learned later.
10. First Power Query Experience
Power Query is primarily the data preparation layer.

Think:

Get → Clean → Transform

Examples of work that can happen there:
- fix data types
- handle missing values
- remove duplicates
- standardize text
- filter rows
- split columns
- combine data
- create transformation columns
Power Query Editor Layout
- Queries pane: tables/queries
- Data preview: transformed version of the data
- Applied Steps: transformations performed on the query
We saw steps such as:

Source → Changed Type → Added Conditional Column

Power Query records transformation steps so they can be repeated when data is refreshed.
11. Circular Dependency Encountered
We initially created MonthNumber as a DAX calculated column based on Month, then attempted to sort Month using MonthNumber.

Power BI reported a circular dependency.

Basic intuition:

A circular dependency occurs when calculations/dependencies form a loop where Power BI cannot determine a valid calculation order.

We fixed the immediate problem by creating the ordering column during the Power Query transformation instead.

Circular dependencies will be studied properly later.
12. Legend and Multiple Lines
For a monthly line chart:
- X-axis: Month
- Y-axis: Sum of Revenue
- Legend: Region
Adding Region to Legend splits the Revenue series into separate regional lines.

Conceptually:

For each Month → group by Region → aggregate Revenue → draw each Region separately

Using Product as the Legend would instead create separate lines for Shoes and T-Shirt.
13. Data Validation
Never assume:
Power BI produced a number, therefore the number must be correct.

Validate using:
- manual calculations
- grand totals
- row counts
- source data
- Excel/SQL when appropriate
- sanity checks
Example:

North ₹160K + South ₹175K = ₹335K

and

Shoes ₹185K + T-Shirt ₹150K = ₹335K

The matching grand total increases confidence that the breakdowns are consistent.
14. Business Thinking
Higher revenue does not automatically mean better performance.

If South generates more revenue than North, investigate other factors such as:
- Profit
- Costs
- Number of stores
- Revenue/profit per store
- Units sold
- Customers/orders
- Targets
- Product mix
- Monthly trends
- Regional differences
A chart may reveal what happened. It does not automatically prove why it happened.
Day 1 Questions & Answers
Q1. Who spent the most money when Quantity and Price are available?
Calculate:

Quantity × Price

Then aggregate spending by customer. If multiple customers tie for first place, report the tie unless the business provides a tie-breaking rule.
Q2. How can Customers and Orders be connected?
Using the common key:

Customers.Customer_ID → Orders.Customer_ID

Do not match Customer_ID to Order_ID.
Q3. What should we inspect in dirty data?
Missing values, inconsistent text, suspicious duplicates, wrong data types, errors, and other quality issues.

Do not automatically delete a suspicious duplicate without checking whether it represents a genuine separate transaction.
Q4. Revenue fell. What should an analyst investigate?
Break the change down by useful dimensions such as product, region, customer, orders, quantity, price, or time to locate what drove the decline.
Q5. Which chart is useful for monthly revenue?
Usually a line chart, because the question concerns change over time.
Q6. What does Power BI broadly do?
It helps transform, model, calculate, analyze, visualize, and communicate data so business questions can be answered.
Q7. Where should Delhi, DELHI, and delhi usually be standardized?
Power Query
Q8. Where are relationships between tables defined?
Data Model
Q9. Where are analytical calculations commonly created?
DAX
Q10. Where are charts and visual analysis created?
Report
Q11. Why did Power BI automatically display "Sum of Revenue"?
Revenue was numeric and the visual needed one value for each category, so Power BI automatically summarized the underlying Revenue rows using SUM.
Q12. What is grain?
The precise business meaning of one row in a dataset.
Q13. Why was Feb → Mar → Jan dangerous?
The Month field was text and its displayed order was not chronological. Correct numbers shown in the wrong order can create a misleading trend.
Q14. Which visual is a good starting point for comparing revenue across 8 product categories?
A bar chart, because it makes category magnitudes easy to compare.
Q15. Why can't higher revenue alone prove that one region performs better?
Because performance may depend on profit, costs, number of stores, targets, customers, units, and other business factors.
Day 1 Progress
Area	Status
Power BI Foundations	🟡 Developing
Power Query	🔴 Just introduced
Data Modelling	🔴 Not started
DAX	🔴 Not started properly
Visualization	🟡 Early
Business Thinking	🟡 Developing
Data Validation	🟡 Early
Key Takeaway
Do not become someone who knows which Power BI button to click but cannot explain the business question, the data, the calculation, or whether the result is trustworthy.

Day 1 complete.
