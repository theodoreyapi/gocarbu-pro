# Implementation Plan - Station Subscription Plans

Integrate the subscription plans API for stations and provide a UI to view and select plans.

## Proposed Changes

### [Models]
#### [NEW] [subscription_plan_model.dart](file:///C:/Users/theod/OneDrive/Documents/mobiles/gocarbupro/lib/models/subscription_plan_model.dart)
- Define `SubscriptionPlan`, `SubscriptionPlansData`, and `SubscriptionPlansResponse` models.

### [Services]
#### [NEW] [subscription_service.dart](file:///C:/Users/theod/OneDrive/Documents/mobiles/gocarbupro/lib/services/subscription_service.dart)
- Implement `getPlans` method to fetch plans from `ApiUrls.getPlanSubscription`.

### [UI]
#### [NEW] [subscription_plans_screen.dart](file:///C:/Users/theod/OneDrive/Documents/mobiles/gocarbupro/lib/screens/stations/subscription/pages/subscription_plans_screen.dart)
- Create a screen to display subscription plans for stations.
- Show plan labels, prices (monthly, quarterly, annual), and features.
- Highlight the current plan if possible.

#### [MODIFY] [profile_screen.dart](file:///C:/Users/theod/OneDrive/Documents/mobiles/gocarbupro/lib/screens/stations/profile/pages/profile_screen.dart)
- Update the "Renouveler" button and plan section to navigate to the new `SubscriptionPlansScreen`.
- Display dynamic plan information if available from session.

## Verification Plan

### Manual Verification
1. Navigate to the Profile tab.
2. Click "Renouveler" or on the current plan card.
3. Verify that the app navigates to the `SubscriptionPlansScreen`.
4. Verify that plans are loaded from the API and displayed correctly (Label, Prices, Features).
5. Switch between Station and Garage targets if necessary (or focus on Station as requested).
