# 📊 Customer Churn Analysis for Subscription Business

> **A comprehensive data analysis project demonstrating end-to-end analytical skills: from data cleaning to executive presentation**

![Project Status](https://img.shields.io/badge/Status-Complete-success)
![Excel](https://img.shields.io/badge/Excel-Advanced-217346)
![SQL](https://img.shields.io/badge/SQL-Proficient-orange)
![Python](https://img.shields.io/badge/Python-Data%20Analysis-blue)

---

## 🎯 Project Overview

This project analyzes **7,043 subscription customers** from a telecommunications company to identify churn patterns, high-risk segments, and actionable retention strategies. The analysis reveals that **26.5% of customers churned**, representing significant revenue loss and opportunities for improvement.

### Business Impact
- **Identified $150K-$300K** in potential annual revenue protection
- **Discovered 3 critical risk factors** driving customer churn
- **Developed 4 priority retention strategies** with measurable KPIs
- **Quantified ROI** for each recommended intervention

---

## 📁 Project Deliverables

| Deliverable | Format | Description |
|------------|--------|-------------|
| **Cleaned Dataset** | `.xlsx` | Processed data with quality fixes and derived features |
| **Exploratory Analysis** | `.xlsx` | Interactive dashboards with segmentation analysis |
| **SQL Queries** | `.sql` | 12 advanced queries demonstrating business logic |
| **Insight Summary** | `.docx` | Executive report with findings and recommendations |
| **Management Presentation** | `.pptx` | 8-slide deck for C-level stakeholders |

---

## 🔍 Key Findings

### 1. Contract Type Drives Churn
- **Month-to-month contracts**: 42.7% churn rate
- **One-year contracts**: 11.3% churn rate  
- **Two-year contracts**: 2.8% churn rate

**💡 Insight**: MTM customers churn at **15x the rate** of two-year contract holders

---

### 2. Early Tenure = High Risk
- **0-1 Year**: 47.7% churn rate
- **3+ Years**: 6.4% churn rate

**💡 Insight**: Customers who survive their first year are **7.5x more likely** to stay long-term

---

### 3. Payment Method Correlation
- **Electronic check**: 45.3% churn rate
- **Automatic payments**: 15.9% churn rate

**💡 Insight**: Payment friction is a strong predictor of churn

---

### 4. Fiber Optic Paradox
- **Fiber optic**: 41.9% churn rate
- **DSL**: 18.9% churn rate

**💡 Insight**: Premium service shows higher churn, suggesting service quality or pricing issues

---

## 🎯 Strategic Recommendations

### Priority 1: Contract Conversion Program
**Target**: Month-to-month customers with 6+ months tenure  
**Action**: Incentivize annual contract adoption  
**Impact**: 15-25% reduction in MTM churn

### Priority 2: First-Year Experience Enhancement
**Target**: All new customers (0-6 months)  
**Action**: Proactive customer success check-ins at 30/60/90 days  
**Impact**: 20-30% reduction in first-year churn

### Priority 3: Automatic Payment Migration
**Target**: Electronic check users  
**Action**: Incentive program for autopay enrollment  
**Impact**: 10-15% reduction in segment churn

### Priority 4: Fiber Quality Investigation
**Target**: Fiber optic customers  
**Action**: Satisfaction survey + network performance analysis  
**Impact**: Identify 2-3 specific pain points

---

## 🛠️ Skills Demonstrated

### Technical Skills
- **Data Cleaning**: Handled missing values, created derived features
- **Excel Analysis**: PivotTables, advanced formulas, data visualization
- **SQL**: Complex queries with JOINs, aggregations, CASE statements, subqueries
- **Python**: pandas, openpyxl, python-docx, python-pptx for automation
- **Statistical Analysis**: Segmentation, cohort analysis, correlation

### Business Skills
- **Problem Framing**: Translated raw data into business questions
- **Analytical Thinking**: Identified patterns and root causes
- **Data Storytelling**: Created compelling narratives from numbers
- **Executive Communication**: Distilled insights for C-level audience
- **Strategic Recommendations**: Developed actionable, prioritized initiatives

---

## 📊 Sample SQL Analysis

```sql
-- High-Risk Customer Identification
SELECT 
    customer_id,
    tenure_months,
    contract,
    monthly_charges,
    churn_score
FROM customer_churn
WHERE churn_value = 0  -- Currently active
  AND (
      (contract = 'Month-to-month' AND tenure_months <= 12)
      OR churn_score >= 75
      OR payment_method = 'Electronic check'
  )
ORDER BY churn_score DESC, monthly_charges DESC
LIMIT 100;
```

```sql
-- Revenue at Risk Analysis
SELECT 
    contract,
    COUNT(*) AS high_risk_customers,
    ROUND(SUM(monthly_charges), 2) AS total_mrr_at_risk,
    ROUND(SUM(cltv), 2) AS total_ltv_at_risk
FROM customer_churn
WHERE churn_value = 0  
  AND churn_score >= 70
GROUP BY contract
ORDER BY total_mrr_at_risk DESC;
```

---

## 📈 Sample Visualizations

### Churn by Contract Type
Month-to-month contracts represent the highest churn risk, with rates **3x higher** than annual contracts.

### Customer Lifecycle Analysis
First-year customers account for **42% of all churn**, highlighting the critical importance of onboarding and early engagement.

### Payment Method Impact
Customers using automatic payments show **3x lower churn** compared to manual payment methods.

---

## 🗂️ File Structure

```
customer-churn-analysis/
│
├── 01_Cleaned_Dataset.xlsx          # Processed data with quality fixes
├── 02_Exploratory_Analysis.xlsx     # Interactive analysis workbook
├── 03_SQL_Queries.sql                # 12 business intelligence queries
├── 04_Insight_Summary.docx           # Executive summary report
├── 05_Management_Presentation.pptx   # Stakeholder presentation
└── README.md                         # This file
```

---

## 🔑 Key Metrics

| Metric | Value |
|--------|-------|
| Total Customers Analyzed | 7,043 |
| Overall Churn Rate | 26.5% |
| Customers Churned | 1,869 |
| Average Customer Lifetime Value | $4,400 |
| Average Monthly Charges | $64.76 |
| Average Tenure | 32.4 months |

---

## 💼 Business Context

**Industry**: Telecommunications / Subscription Services  
**Challenge**: High customer churn threatening revenue stability  
**Stakeholders**: C-suite executives, Product teams, Customer Success  
**Timeline**: 2-week analysis sprint  

**Why This Matters**: Customer acquisition costs are 5-25x higher than retention costs. A 5% increase in retention can increase profits by 25-95%. This analysis provides a data-driven roadmap to reduce churn and protect revenue.

---

## 🚀 How to Use This Analysis

1. **Review the Cleaned Dataset** to understand data structure and transformations
2. **Explore the Analysis Workbook** for interactive dashboards and pivot tables
3. **Run SQL Queries** against your own database to replicate insights
4. **Read the Executive Summary** for detailed findings and recommendations
5. **Present the Deck** to stakeholders for decision-making

---

## 📚 Methodology

1. **Data Collection**: Imported 7,043 customer records from Excel
2. **Data Cleaning**: 
   - Fixed 11 missing values in Total Charges field
   - Created derived features (tenure categories, charge segments)
   - Validated data quality and consistency
3. **Exploratory Analysis**:
   - Segmentation by contract type, tenure, service type, payment method
   - Churn rate calculations across segments
   - Correlation analysis between features and churn
4. **SQL Analysis**: Developed 12 queries for operational insights
5. **Insight Generation**: Identified patterns and root causes
6. **Recommendation Development**: Prioritized actions by impact and feasibility
7. **Communication**: Created executive-ready deliverables

---

## 🎓 Learning Outcomes

Through this project, I demonstrated:
- **End-to-end analytical workflow** from raw data to executive presentation
- **Business acumen** in translating data into strategy
- **Technical proficiency** across Excel, SQL, and Python
- **Communication skills** for both technical and executive audiences
- **Problem-solving** with data-driven recommendations

---

## 📧 Contact

**Your Name**  
📧 alfiia.zholdosheva1@gmail.com
💼 www.linkedin.com/in/alfiia-zholdosheva-62836a30b  

---

## 📄 License

This project is created for portfolio demonstration purposes. The dataset is publicly available for educational use.

---

## ⭐ Acknowledgments

- Dataset source: Telco Customer Churn (publicly available dataset)
- Tools: Excel, SQL, Python (pandas, openpyxl, python-docx, python-pptx)
- Inspiration: Real-world subscription business challenges

---

**⭐ If you found this analysis valuable, please star this repository!**

*Last Updated: February 2026*
