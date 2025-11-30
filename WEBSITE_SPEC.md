# WEBSITE_SPEC.md - Charity (Confidential Charity Platform)

> **NOTE:** This file is for the frontend developer. After the website is created, this file can be deleted from the repository.

## General Description

Charity is a blockchain-based charity platform with encrypted donations and fund distribution. Donation amounts and charity needs remain private while ensuring transparency through aggregated reports.

## Website Structure

### Home Page (/)

**Header:**
- Logo "Charity" (click → home)
- Navigation:
  - "Charities" (click → /charities)
  - "Donate" (click → /donate)
  - "My Donations" (click → /my-donations)
  - "Impact" (click → /impact)
- "Connect Wallet" button

**Hero:**
- Title: "Private Giving, Public Impact"
- Subtitle: "Donate to causes with encrypted amounts and track real impact"
- Button "Browse Charities" (click → /charities)

**Features:**
- "Encrypted Donations" - donation amounts stay private
- "Private Impact" - track impact without revealing details
- "Verified Charities" - all charities are verified
- "Transparent Reports" - aggregated transparency reports

### Page "Charities" (/charities)

**Charity List:**
- Cards for each charity:
  - Charity Name
  - Category (Education, Health, Environment, etc.)
  - Description
  - Current Needs (encrypted, shown as "***")
  - Total Donations Received (encrypted, shown as "***")
  - Impact Score (encrypted, shown as "***")
  - Verification Badge
  - Button "View Details"
  - Button "Donate Now"

**Filters:**
- By Category
- By Verification Status
- By Impact Score (encrypted range)
- Sort by: Newest, Most Donations, Highest Impact

### Page "Donate" (/donate/[charityId])

**Charity Details:**
- Charity name and description
- Category and verification status
- Current needs (encrypted, shown as "***")
- Impact history (encrypted metrics)

**Donation Form:**
- Field "Amount" (number, in tokens)
  - Button "Quick Amounts" (10, 50, 100, 500)
  - Balance display
- Field "Purpose" (optional text, will be encrypted)
- Field "Anonymous" (checkbox - hide donor identity)
- Estimated Impact (encrypted, shown as "***")
- Button "Encrypt & Donate"
  - On click: encrypts amount and creates donation
  - Shows "Processing donation..."
  - After success: "Donation successful!"
  - Redirects to /my-donations

### Page "My Donations" (/my-donations)

**Tabs:**
- "All Donations" (complete history)
- "Active" (recent donations)
- "Impact" (donation impact tracking)

**Tab "All Donations":**
- Table of donations:
  - Columns: Date, Charity, Amount (encrypted, button "Decrypt"), Purpose (encrypted), Status, Actions
  - Button "View Details"
  - Button "Decrypt Amount"
  - Button "Track Impact"

**Tab "Active":**
- Recent donations with status
- Distribution progress
- Impact updates

**Tab "Impact":**
- Total impact created (encrypted, button "Decrypt")
- Impact by charity (encrypted)
- Impact metrics (encrypted)
- Button "View Impact Report"

### Page "Impact" (/impact)

**Impact Overview:**
- Total Impact Created (encrypted, button "Decrypt")
- Impact by Category (encrypted)
- Impact Timeline (encrypted metrics)
- Top Charities by Impact (encrypted)

**Impact Reports:**
- Aggregated impact reports (decrypted totals)
- Impact by category
- Success stories
- Transparency metrics

### Page "Register Charity" (/register-charity)

**Registration Form:**
- Field "Charity Name" (text)
- Field "Description" (textarea)
- Field "Category" (dropdown)
- Field "Initial Needs" (number, will be encrypted)
- Field "Verification Documents" (file upload)
- Field "Wallet Address" (address)
- Button "Encrypt & Register"
  - On click: encrypts needs and registers charity
  - Shows "Registering charity..."
  - After success: "Charity registered successfully"
  - Redirects to /charities

## Common UI Elements

### Modals

**Modal "Charity Details":**
- Full charity information
- Encrypted needs shown as "***"
- Button "Decrypt Needs" (for verified users)
- Button "Donate"
- Button "Close"

**Modal "Donation Confirmation":**
- Donation summary
- Encrypted amount shown as "***"
- Selected charity
- Buttons: "Cancel", "Confirm & Encrypt"

**Modal "Impact Report":**
- Impact metrics (encrypted)
- Button "Decrypt Impact"
- Visualizations
- Button "Close"

### Notifications
- "Donation created successfully" (green)
- "Charity registered successfully" (green)
- "Impact updated" (info)
- "Funds distributed" (success)

### Loading
- "Encrypting donation..."
- "Processing donation..."
- "Decrypting impact..."
- "Registering charity..."

## Navigation
- `/` - Home
- `/charities` - Browse charities
- `/donate/[id]` - Donate to charity
- `/my-donations` - My donation history
- `/impact` - Impact tracking
- `/register-charity` - Register new charity

## Design
- Charity/compassion theme
- Warm, trustworthy colors
- Clear call-to-action buttons
- Impact visualizations
- Responsive design

## Technical Requirements
- Web3 wallet integration (MetaMask only)
- Zama FHEVM for donation/impact encryption
- Display encrypted data as "***"
- Donation processing mechanism
- Impact tracking system
- Decryption on request for transparency

