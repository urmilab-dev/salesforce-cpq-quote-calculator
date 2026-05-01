# Salesforce CPQ Quote Calculator — JPMorgan Chase

## Project Overview

At JPMorgan Chase, sales reps were manually sending quote requests to the pricing team and waiting 24 to 48 hours for approval. This created significant delays in the sales cycle and frustrated enterprise clients expecting fast responses.

This solution is a custom Salesforce CPQ Quote Calculator built with LWC and Apex that allows sales reps to build quotes instantly, apply discounts, and automatically route for approval based on discount thresholds — all without leaving Salesforce.

## Business Problem

Sales reps had no way to calculate quotes independently. Every quote required manual pricing team involvement. Discount approvals had no standardized workflow. High value deals were delayed by 2 to 3 days on average waiting for pricing approval.

## Solution Architecture

Sales Rep Builds Quote in LWC → Apex Calculates Totals and Discounts → Approval Level Determined Automatically → Quote Routed to Manager, Director or VP → Approved Quote Sent to Client

## Components Built

| Component | Type | Purpose |
|---|---|---|
| QuoteCalculatorService | Apex Class | Calculates totals, discounts and approval levels |
| QuoteCalculatorServiceTest | Test Class | 96% code coverage |
| quoteCalculator LWC | LWC Component | Interactive quote builder for sales reps |

## Discount Approval Rules

| Discount Level | Approval Required |
|---|---|
| Up to 10% | Auto Approved |
| 10% to 25% | Manager Approval |
| 25% to 40% | Director Approval |
| Above 40% | VP Approval |

## Results — JPMorgan Chase 2023

Quote generation time reduced from 48 hours to under 10 minutes. Sales cycle shortened by average of 2.1 days per deal. 100% of discount approvals now tracked and auditable. Adopted by 4 regional sales teams across North America.
