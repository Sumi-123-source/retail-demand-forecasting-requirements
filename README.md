# Retail Demand Forecasting System: Requirements Analysis

A business analysis project that defines the requirements and data design for a system to forecast demand across a restaurant chain's stores in Nepal.

The work shown here is my own. It was submitted as part of a team assignment for the MSc Business Analytics at Dublin Business School (2025). The scenario is hypothetical, and McDonald's was used as the example company. The project is not affiliated with or endorsed by McDonald's.

## The problem

A restaurant chain entering Nepal would need to manage stock across different regions, seasons and festivals. Poor forecasts lead to food waste when stores over-order, and items run out when they under-order.

**Goals**

- Forecast demand for each item using past sales, seasons, local events and weather
- Match stock levels to expected demand and reduce food waste
- Give managers and analysts the data to plan promotions, staffing and orders

## Requirements elicitation plan

| Week | Activity | Purpose |
|---|---|---|
| 1 | Stakeholder identification | Agree who needs to be involved |
| 2-3 | Interviews and early research | Understand needs and expectations |
| 4 | Workshops | Resolve confusion and agree priorities |
| 5-6 | Observation and document review | See how similar restaurants work day to day |
| 7 | Surveys | Measure needs across a wider group |
| 8 | Review and validation | Separate functional and non-functional requirements |
| 9 | Feedback and approval | Refine and sign off the requirements |
| 10 | Prototyping | Visualise the main features |

## Non-functional requirements

- **Performance:** forecasts and alerts update every 5 minutes during opening hours
- **Availability:** 99.9% uptime
- **Scalability:** supports more than 100 outlets
- **Usability:** key tasks take three clicks or fewer
- **Security:** role-based access, two-factor authentication and compliance with local data laws

## Requesting a forecast

```mermaid
sequenceDiagram
    actor SM as Store Manager
    participant RDFS as Forecasting System
    participant FE as Forecast Engine
    participant DR as Data Repository
    SM->>RDFS: Request forecast for a product, store and date
    RDFS->>RDFS: Validate request and permissions
    RDFS->>FE: Request forecast
    FE->>DR: Retrieve sales, promotion and event data
    DR-->>FE: Return data
    FE->>FE: Analyse data and generate forecast
    FE-->>RDFS: Return predicted quantity
    RDFS-->>SM: Show forecast
    SM->>SM: Adjust inventory and staffing
```

## Data model

![Entity relationship diagram with nine tables](er-diagram.png)

The full SQL is in [`schema.sql`](schema.sql).

**What I would improve next**

- Add `StoreID` to `Order` and `Forecast`, so that sales and forecasts can be compared by store
- Link `Employee` to `Store`, and `Event` to the stores or regions it affects
- Store prices as `DECIMAL` instead of `INT`

## Skills used

Requirements elicitation, process modelling, data modelling, SQL, Lucidchart

## Author

Sumi Mandal
