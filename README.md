# Decentralized Public Scrap Metal and Recycling Regulation System

A comprehensive blockchain-based system for regulating scrap metal and recycling operations, built on the Stacks blockchain using Clarity smart contracts.

## Overview

This system provides transparent, immutable regulation of scrap metal operations through five interconnected smart contracts:

1. **Dealer Licensing Contract** - Issues and manages permits for scrap metal businesses
2. **Theft Prevention Contract** - Monitors transactions to prevent theft of valuable metals
3. **Environmental Compliance Contract** - Ensures proper handling of hazardous materials
4. **Transportation Permits Contract** - Manages permits for scrap metal transportation
5. **Price Monitoring Contract** - Tracks market prices and detects unusual activity

## Key Features

- Decentralized permit issuance and management
- Real-time transaction monitoring for theft prevention
- Environmental compliance tracking
- Transportation permit validation
- Market price monitoring and anomaly detection
- Transparent regulatory oversight

## Contract Architecture

### Dealer Licensing Contract
- Issues business licenses with unique IDs
- Tracks license status and expiration dates
- Manages license renewals and suspensions
- Stores business information and compliance history

### Theft Prevention Contract
- Records all scrap metal transactions
- Flags suspicious activity patterns
- Maintains seller verification requirements
- Tracks high-risk items like copper wire and catalytic converters

### Environmental Compliance Contract
- Monitors hazardous material handling
- Tracks proper disposal of batteries and fluids
- Issues compliance certificates
- Records environmental violations

### Transportation Permits Contract
- Issues permits for scrap metal hauling
- Validates vehicle registrations
- Tracks permit usage and violations
- Manages permit renewals

### Price Monitoring Contract
- Records daily scrap metal prices
- Detects unusual market fluctuations
- Provides price history and trends
- Alerts on potential market manipulation

## Getting Started

1. Install dependencies: \`npm install\`
2. Run tests: \`npm test\`
3. Deploy contracts: \`clarinet deploy\`

## Testing

The system includes comprehensive tests using Vitest to ensure contract functionality and security.

## Compliance

This system helps jurisdictions maintain regulatory compliance while providing transparency and reducing bureaucratic overhead through blockchain automation.
