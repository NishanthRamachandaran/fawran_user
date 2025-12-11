# Fawran User App - Project Structure Guide

## Overview
Successfully integrated the complete UI design with providers, media queries, and clean architecture. The app now has a home page with multiple sections for managing accounts, beneficiaries, transactions, and requests.

## Project Structure

```
lib/
├── main.dart                           # Entry point - loads HomePage
└── features/
    └── fawran/
        ├── constants/                  # App constants
        └── presentation/               # UI Layer (as requested)
            ├── pages/
            │   ├── home_page.dart             # ✨ NEW - Main home page with all sections
            │   ├── new_fawran_request_page.dart
            │   ├── confirm_request_page.dart
            │   ├── confirm_sucessful.dart
            │   └── request_to_pay_page.dart
            │
            ├── widgets/
            │   ├── alias_card.dart            # Display alias/account card
            │   ├── alias_accounts_section.dart# Accounts section with horizontal scroll
            │   ├── action_bottom_sheet.dart   # Action menu for beneficiaries
            │   ├── beneficiary_tile.dart      # Individual beneficiary list item
            │   ├── beneficiary_section.dart   # ✨ NEW - Beneficiary section with provider
            │   ├── favourite_avatar_tile.dart # Favourite contact card
            │   ├── favourites_section.dart    # Horizontal scrollable favourites
            │   ├── recent_transaction_tile.dart
            │   ├── recent_transactions_section.dart  # ✨ NEW - Transactions section with provider
            │   ├── request_card.dart
            │   ├── request_section.dart       # Money requests section
            │   ├── request_tabs.dart
            │   ├── section_header.dart        # Reusable section header
            │   └── transfer_options_bottom_sheet.dart  # ✨ NEW - Transfer options menu
            │
            ├── controllers/
            │   └── providers.dart             # ✨ NEW - All Riverpod providers
            │
            ├── models/
            │   └── models.dart                # ✨ NEW - Data models
            │
            └── data/
                └── lists.dart                 # ✨ NEW - Mock data lists
```

## Key Features Implemented

### 1. **Home Page** (`home_page.dart`)
- Main landing page with floating action button for transfers
- Displays all sections below
- Navigates to NewFawranRequestPage when "Transfers" is selected
- Uses MediaQuery for responsive design

### 2. **Sections with Provider Integration**
- **Alias Accounts Section**: Horizontal scrollable card view
- **Favourites Section**: Quick access to favorite contacts
- **Request Money Section**: Shows received/sent money requests with tabs
- **Beneficiaries Section**: Full list with favourite toggle (uses Riverpod provider)
- **Recent Transactions Section**: Shows transaction history

### 3. **Bottom Sheet for Transfers**
- Shows 4 options: Transfers, Requests, Bill Payments, Service Payments
- Grid layout with icons and labels
- Responsive with MediaQuery

### 4. **Providers (Riverpod)**
All state management is handled in `controllers/providers.dart`:

```dart
// Beneficiary list with toggle favorite functionality
final beneficiaryListProvider = NotifierProvider<BeneficiaryListNotifier, List<Beneficiary>>(...)

// Other providers for read-only data
final aliasListProvider = Provider<List<AliasModel>>(...)
final recentTransactionsProvider = Provider<List<RecentTransaction>>(...)
final favouriteListProvider = Provider<List<FavouriteItem>>(...)
final receivedRequestsProvider = Provider<List<RequestItem>>(...)
final sentRequestsProvider = Provider<List<RequestItem>>(...)
```

## Responsive Design
All widgets use **MediaQuery** for responsive sizing:
- `screenWidth = MediaQuery.of(context).size.width`
- `screenHeight = MediaQuery.of(context).size.height`

All dimensions are calculated as percentages:
- Padding: `screenWidth * 0.04`
- Font sizes: `screenWidth * 0.035`
- Icon sizes: `screenWidth * 0.08`

## Data Models

### Models in `models.dart`:
- **AliasModel**: Account/alias information
- **Beneficiary**: Recipient details with favourite flag
- **RequestItem**: Money request details
- **RecentTransaction**: Transaction history
- **FavouriteItem**: Favourite contact

## Mock Data
All mock data is in `data/lists.dart`:
- `aliasList`: Sample accounts
- `beneficiaryList`: Sample beneficiaries
- `receivedRequests`/`sentRequests`: Sample requests
- `recentTransactions`: Sample transaction history
- `favouriteList`: Sample favourite contacts

## Navigation Flow

```
main.dart (HomePage)
    ↓
home_page.dart (with all sections)
    ↓
[Click FAB] → TransferOptionsBottomSheet
    ↓
[Select Transfers] → NewFawranRequestPage
```

## Usage Examples

### Using Beneficiary Provider:
```dart
final beneficiaries = ref.watch(beneficiaryListProvider);

// Toggle favourite
ref.read(beneficiaryListProvider.notifier).toggleFavourite(index);
```

### Showing Transfer Options:
```dart
_showTransferOptions(context) {
    showModalBottomSheet(
        context: context,
        builder: (context) => TransferOptionsBottomSheet(...)
    );
}
```

## Dependencies Used
- `flutter_riverpod`: State management
- `flutter`: UI framework
- Core Flutter Material widgets only (no external UI libraries)

## Notes
- All UI uses Flutter's built-in Material widgets
- SVG images are handled as asset images (using Image.asset)
- PopupMenuButton used instead of flutter_slidable for simplicity
- All measurements are responsive with MediaQuery
- No SetState used - purely Riverpod provider-based state management

## Next Steps
1. Connect to actual API endpoints
2. Add navigation routes
3. Implement network calls for real data
4. Add input validation
5. Handle error states

---
**Created**: December 10, 2025
**Architecture**: Clean Architecture with Riverpod
**State Management**: Riverpod (NotifierProvider for mutable state)
