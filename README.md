COVID-19 Data Exploration Using SQL

Project Overview 

This project performs Exploratory Data Analysis (EDA) on global COVID-19 datasets using SQL in Microsoft SQL Server.
The goal of this project is to analyze infection trends, mortality rates, and vaccination progress across countries and continents using advanced SQL techniques.
This project demonstrates strong SQL skills including data cleaning, aggregations, joins, window functions, CTEs, and views.

Dataset Information

The datasets used:
CovidDeaths.csv
CovidVaccinations.csv

These datasets contain:
Country-level COVID cases
Death statistics
Population data
Vaccination data
Date-wise records

Tools & Technologies Used:
SQL Server
Microsoft SQL Server Management Studio (SSMS)
CSV Datasets
GitHub

Business Questions Solved:

What is the death percentage among confirmed cases?
Which countries have the highest infection rate compared to population?
Which countries have the highest total deaths?
Which continent was most affected?
What are the global daily case & death trends?
How did vaccination progress over time?
What percentage of population is vaccinated?

SQL Concepts Applied:
This project demonstrates practical use of:
SELECT, WHERE, GROUP BY, ORDER BY
Aggregate Functions (SUM, MAX, COUNT)
INNER JOIN
Window Functions (SUM() OVER PARTITION BY)
Common Table Expressions (CTE)
Views
Data Cleaning Techniques

Key Analysis Performed:
Total Cases vs Total Deaths
Calculated death percentage to evaluate severity of COVID-19 in different countries.
Highest Infection Rate by Country
Identified countries with highest infection percentage relative to population.
Highest Death Count
Analyzed total death counts country-wise and continent-wise.
Global Trends Over Time
Computed daily global new cases and new deaths.

Vaccination Analysis:
Joined deaths and vaccination tables
Calculated rolling people vaccinated using window function
Computed vaccination percentage of population
