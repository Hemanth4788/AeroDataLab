# Airline Operations & Passenger Analytics System

## 1. Business Problem

Airlines operate on thin margins and need accurate analytics on passengers, routes, and operations to grow profitably and maintain service quality. This project simulates a real-world analytics system for airlines similar to IndiGo, Emirates, and Delta to monitor passenger growth, flight delays, route performance, and airport traffic.

## 2. Objectives

- Analyze passenger growth trends by airline, route, and geography.
- Measure flight delays and on-time performance.
- Identify the most popular and high-revenue routes.
- Evaluate airport traffic and operational efficiency.
- Provide management with interactive dashboards and clear KPIs.

## 3. Data Sources & Modeling

Synthetic datasets:
- Airlines, Airports, Flights, Passengers, Bookings, FlightPerformance (see `datasets/`).

Data model (star schema):
- Fact tables:
  - FactBookings (from Bookings, one row per booking).
  - FactFlightPerformance (from FlightPerformance, one row per flight).
- Dimension tables:
  - DimAirline (Airlines), DimAirport (Airports), DimFlight (Flights),
    DimPassenger (Passengers), DimDate (generated in Power BI).

Key relationships:
- Airlines → Flights → Bookings / FlightPerformance.
- Passengers → Bookings.
- Airports → Flights (origin and destination roles).
- Date → Bookings[BookingDate], Date → FlightPerformance[DepartureDate].

## 4. Tools & Techniques

- Advanced Excel:
  - Data cleaning (Remove Duplicates, TRIM, PROPER), derived columns (age groups, delay hours), monthly revenue with SUMIFS.
- SQL:
  - Schema creation and analytical queries with JOIN, GROUP BY, ORDER BY, aggregate and conditional logic.
- Power Query:
  - CSV ingestion, data type conversion, null handling, delay category creation.
- Power BI & DAX:
  - Data modeling, relationships, core measures such as Total Passengers, Total Revenue, Average Delay, On-Time Performance, MoM growth.
- Generative AI (conceptual):
  - Narrative summaries of KPI changes and anomaly detection for unusual delay patterns.

## 5. Key KPIs

- Total Passengers and Passenger Growth (MoM).
- Total Revenue and Revenue Growth (MoM).
- Average Ticket Price and Revenue per Passenger.
- Total Flights and Average Delay (minutes).
- On-Time Performance (%) by airline, route, and airport.
- Route popularity by passenger count and revenue.

## 6. Dashboard Design

### Airline Overview

- KPI cards: Total Passengers, Total Revenue, Total Flights, Average Delay (Minutes), On-Time Performance %.
- Line/column charts for passenger and revenue trends by month and by airline.
- Matrix by airline and year showing passengers, revenue, and average delay.

### Route Analytics

- Bar chart of route popularity (Source–Destination vs Passenger Count).
- Map of airport traffic with bubble size = passengers, color = average delay.
- Table of routes with passengers, revenue, and delay metrics.

### Delay Analytics

- Donut chart of delay categories (On Time, Moderate Delay, Severe Delay).
- Bar chart of airlines by average delay.
- Bar chart of routes by average delay.

### Revenue Analytics

- Column chart of revenue by airline.
- Treemap of revenue by route.
- Table of revenue per passenger and revenue per flight for each airline and route.

## 7. Representative Insights

- Emirates Connect long-haul routes (e.g., Dubai–New York) generate the highest revenue due to higher ticket prices.
- Delhi–Mumbai and Dubai–Singapore are the most popular routes by passenger volume and show robust growth.
- Flights into JFK and Frankfurt exhibit higher average delays, suggesting hub congestion and turnaround challenges.
- Passenger volumes increase in February–March on Asia–Middle East routes, aligning with holiday seasons and indicating opportunities for seasonal capacity changes.
- On-time performance for some long-haul routes is below target, highlighting the need for schedule buffering or process improvements at specific hubs.

## 8. Future Enhancements

- Integrate real-world open flight and delay data.
- Add seat capacity and calculate more accurate load factor and yield metrics.
- Implement time-series forecasting for passenger demand and revenue.
- Use generative AI to automatically generate weekly executive narrative summaries from the Power BI dataset.

