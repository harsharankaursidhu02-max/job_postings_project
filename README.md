# Data Analyst Job Market Analysis | SQL Project

## Project Overview

This project focuses on analysing the Data Analyst job market using SQL to identify the most in-demand technical skills, highest-paying job opportunities, and skills associated with competitive salaries.

The primary objective was to explore job market trends through SQL queries, extract meaningful insights from job posting data, and understand the relationship between technical skills, salary levels, and remote work opportunities.

I completed this project as part of my SQL learning journey, following the SQL course by **Luke Barousse**. Throughout the learning process, I worked on writing and executing SQL queries, exploring relational datasets, and interpreting the results to develop practical data analytics skills.

---

## Tools & Technologies

- **SQL:** Data extraction, transformation, aggregation, and analysis.
- **Database:** PostgreSQL-compatible SQL environment.
- **Database Tables:** `job_postings_fact`, `skills_dim`, `skills_job_dim`, and `company_dim`.
- **GitHub:** Project documentation and version control.

---

## Project Questions & SQL Analysis

The project is divided into five SQL analyses, each addressing a different aspect of the Data Analyst job market.

### 1. Identifying the Most In-Demand Skills

**SQL File:** `in_demand_skills.sql`

**Objective:**

Identify the most frequently requested technical skills across Data Analyst job postings.

**Approach:**

I created a CTE named `demand_skills` to combine job posting information with the corresponding skill data. I used LEFT JOIN operations to connect the job postings table with the skills mapping and skills dimension tables.

I then filtered the records to include Data Analyst-related job titles and calculated the frequency of each skill using COUNT(). Finally, I grouped the results by skill and ranked them in descending order of demand.

#### Visualization – Most In-Demand Skills

The following chart illustrates the top 15 most frequently requested
skills across Data Analyst job postings.

<p align="center">
  <img src="Top 15 Most In-Demand Skills for Data Analyst Jobs.png"
       alt="Top 15 Most In-Demand Skills for Data Analyst Jobs"
       width="850">
</p>
**Key Insights:**

- SQL emerged as the most frequently requested skill, with 110,380 occurrences.
- Excel ranked second with 75,348 occurrences.
- Python secured the third position with 68,409 occurrences.
- Tableau and Power BI demonstrated substantial demand, highlighting the importance of data visualization.
- SQL, Excel, and Python represent a strong foundational skill combination for aspiring Data Analysts.

**Business Value:**

This analysis helps identify the technical competencies most frequently requested by employers and provides direction for prioritizing professional skill development.

---

### 2. Identifying the Highest-Paying Data Analyst Jobs

**SQL File:** `top_paying_jobs.sql`

**Objective:**

Identify the highest-paying Data Analyst job opportunities and examine the companies offering competitive average salaries.

**Approach:**

I joined the job postings table with the company dimension table using `company_id` to retrieve company names alongside job posting information.

I filtered the records to include Data Analyst-related job titles and excluded postings with NULL annual salary values.

I sorted the results in descending order of annual salary to identify the highest-paying opportunities.

Additionally, I performed a separate analysis to calculate the average annual salary offered by each company and identified the top 20 companies based on average compensation.

**Key Insights:**

- The analysis identifies individual Data Analyst job postings offering the highest annual salaries.
- Comparing company-level average salaries provides another perspective on compensation across employers.
- Salary differences highlight the importance of evaluating opportunities based on both job-level and company-level compensation.

**Business Value:**

This analysis helps job seekers identify potentially lucrative employment opportunities and understand salary variations across companies.

---

### 3. Identifying the Skills Required for Data Analyst Roles

**SQL File:** `required_skills.sql`

**Objective:**

Retrieve the skills associated with Data Analyst job postings to understand the technical requirements employers specify when advertising these positions.

**SQL Concepts Used:**
- INNER JOIN
- Relational table relationships
- SELECT
- WHERE
- Column selection and filtering

**Approach:**

I joined the job postings table with the skills mapping table using `job_id` and connected the resulting records with the skills dimension table using `skill_id`.

I selected relevant information, including:

- Job title
- Job ID
- Average annual salary
- Job location
- Skill ID
- Skill name

I filtered the results using the job title condition to retrieve Data Analyst-related job postings.

**Business Value:**

This query establishes the relationship between job opportunities and their associated technical requirements. It provides the underlying skill-level information used for further market demand and salary analysis.
---

### 4. Identifying the Highest-Paying Skills

**SQL File:** `top_paying_skills.sql`

**Objective:**

Determine which technical skills are associated with the highest average annual salaries among Data Analyst job postings.

**Approach:**

I connected the job postings table with the skills mapping and skills dimension tables to associate individual job postings with their required technical skills.

I filtered the dataset to include Data Analyst positions with non-NULL annual salary information.

I then calculated the average annual salary for each skill using AVG() and rounded the results to whole numbers using ROUND().

Finally, I sorted the results in descending order of average salary to identify the highest-paying skills.

**Key Insights:**

- SVN ranked first with an average annual salary of 400,000.
- Solidity ranked second with an average annual salary of 179,000.
- Couchbase followed with an average annual salary of 160,515.
- DataRobot and Golang also demonstrated comparatively high average salaries.
- Machine learning technologies such as MXNet, Keras, and PyTorch appeared among the higher-paying skills.

**Business Value:**

This analysis provides insight into the financial relevance of specialized technical competencies and helps identify potential areas for professional development and career advancement.

---

### 5. Identifying the Most Optimal Skills

**SQL File:** `most_optimal_skills.sql`

**Objective:**

Identify technical skills that combine competitive average annual salaries with measurable demand in remote Data Analyst opportunities.

**Approach:**

I joined the job postings table with the skills mapping and skills dimension tables to connect job postings with their associated technical skills.

I applied three filtering conditions:

- Restricted job titles to Data Analyst positions.
- Excluded records with NULL annual salaries.
- Included only fully remote opportunities using `job_work_from_home = TRUE`.

I calculated the demand count for each skill using COUNT() and its average annual salary using AVG().

I then used the HAVING clause to retain skills appearing in more than 10 job postings, helping exclude skills with relatively limited representation.

Finally, I ranked the results primarily by average annual salary and secondarily by demand count, both in descending order, and returned the top 30 results.
#### Visualization – Optimal Skills for Remote Data Analyst Roles

This visualization compares the average annual salary
and demand count of technical skills in remote
Data Analyst job postings.

<p align="center">
  <img src="images/optimal_skills_remote_data_analyst.png"
       alt="Optimal Skills for Remote Data Analyst Roles"
       width="850">
</p>
**Key Insights:**

- Go ranked highest with an average annual salary of 115,320.
- Confluence followed with an average salary of 114,210.
- Hadoop and Snowflake demonstrated strong compensation levels.
- Azure, BigQuery, and AWS highlighted the importance of cloud technologies.
- Looker recorded a demand count of 49 among the displayed results, demonstrating that higher salary does not necessarily correspond to higher demand.
- The analysis revealed the importance of evaluating compensation and market demand together.

**Business Value:**

This analysis helps identify technical skills that offer a combination of competitive compensation and market demand in remote Data Analyst opportunities. It also supports more informed career planning and skill prioritization.

---


## Overall Project Findings

Through these five SQL analyses, I explored different dimensions of the Data Analyst job market.

The findings highlight several important observations:

1. SQL, Excel, and Python are among the most frequently requested technical skills.
2. Tableau and Power BI demonstrate the importance of data visualization and business intelligence.
3. Specialized technologies can be associated with substantially different average salary levels.
4. Remote Data Analyst opportunities demonstrate demand for cloud computing, programming, database management, and business intelligence technologies.
5. Evaluating both skill demand and average salary provides a broader perspective than examining either metric independently.

Overall, this project helped me understand how SQL can be used to transform raw job posting data into meaningful insights that support career planning and data-driven decision-making.

---

## Skills Demonstrated

Through this project, I gained practical experience with:

- Writing SQL queries for real-world analytical problems.
- Retrieving and combining data from multiple relational tables.
- Understanding INNER JOIN and LEFT JOIN operations.
- Using Common Table Expressions (CTEs) to structure queries.
- Applying aggregate functions such as COUNT() and AVG().
- Grouping and filtering aggregated results.
- Working with NULL values.
- Using HAVING to filter grouped records.
- Ranking and sorting analytical results.
- Translating query outputs into meaningful business insights.

---

## Learning Source & Acknowledgement

This project was completed as part of my SQL learning journey while following **Luke Barousse's SQL course**.

I would like to acknowledge Luke Barousse for providing the educational guidance and practical learning resources that helped me understand SQL concepts and apply them to job market analysis.

The project reflects my hands-on practice, query execution, exploration of the dataset, and interpretation of analytical results while following the course material.

---

## Conclusion

This project represents an important step in developing my SQL and data analytics skills. By analysing job postings, salary information, and technical skill requirements, I gained practical exposure to how SQL can be applied to solve business-oriented analytical problems.

It strengthened my understanding of relational databases, data manipulation, aggregation, and analytical thinking while helping me develop a clearer understanding of the technical skills valued in the Data Analyst job market.

**The project demonstrates my ability to write SQL queries, analyse structured data, and communicate findings through meaningful business insights.**
