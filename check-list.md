# LPZip Project Development Checklist

### Week 1: Foundations & Design System
- [ ] **Phase 1: Project Setup & Initial Design**
  - [ ] Initialize Flutter Project & Setup Git
  - [ ] Define Project Structure (core, data, domain, presentation)
  - [ ] Add base dependencies: `firebase_core`, `cloud_firestore`, `firebase_auth`, `naver_map_plugin`, etc.
  - [ ] Create initial wireframes and user stories based on PRD.
  - [ ] Design system in Figma: define color palette, typography, and reusable components.

### Week 2: Authentication & Onboarding
- [ ] **Phase 2: User Authentication & Profile Setup**
  - [ ] Implement Firebase Authentication (Social & Mobile Login).
  - [ ] Create animated splash screen.
  - [ ] Build the onboarding flow:
    - [ ] Terms of Service & Privacy Policy agreement screen.
    - [ ] Nickname selection screen with validation (duplicate check).
    - [ ] Household type selection screen.
  - [ ] Store user profile data in Cloud Firestore.

### Week 3: Bill Registration & OCR
- [ ] **Phase 3: Core Feature - Bill Upload**
  - [ ] Design the bill registration UI.
  - [ ] Integrate OCR service (Google ML Kit or Kakao Vision API).
  - [ ] Implement logic to extract data from a bill image (unit price, usage, date).
  - [ ] Develop the address input/confirmation screen.
  - [ ] Save registered bill data to Firestore, linked to the user.
  - [ ] Add subtle animation reminders for monthly registration.

### Week 4: Home Dashboard
- [ ] **Phase 4: Main User Interface**
  - [ ] Build the Home screen layout.
  - [ ] Implement the top 5 cheapest LPG providers carousel (updates every 4s).
  - [ ] Create a price comparison chart (e.g., using `fl_chart`).
  - [ ] Add a quick access button to the bill upload flow.
  - [ ] Implement the main navigation bar (Home, Upload, Map, MyPage).
  - [ ] Add smart prompts for users who need to upload a bill.

### Week 5: Map-Based Price Comparison
- [ ] **Phase 5: Interactive Map View**
  - [ ] Integrate Naver Maps SDK into a dedicated screen.
  - [ ] Fetch and display household data as custom markers/bubbles on the map.
  - [ ] Implement marker click to show detailed info (supplier, date, etc.).
  - [ ] Develop filtering functionality:
    - [ ] Filter by home type.
    - [ ] Filter by region.
    - [ ] Filter by LPG provider.
    - [ ] Toggle for "Favorites only" and "My home" highlight.
  - [ ] Implement "add to favorites" functionality.

### Week 6: MyPage & Settings
- [ ] **Phase 6: User Profile Management**
  - [ ] Build the MyPage screen UI.
  - [ ] Implement "Edit Profile" functionality (nickname, home type, address).
  - [ ] Implement password change flow with secondary auth.
  - [ ] Create static pages for Privacy Policy & Terms of Use.
  - [ ] Implement notification settings (enable/disable specific notifications).
  - [ ] Integrate Firebase Cloud Messaging (FCM) for push notifications.
  - [ ] Build FAQ and customer support inquiry form.
  - [ ] Implement account deletion flow.

### Week 7: Integration & Polish
- [ ] **Phase 7: Testing & Refinement**
  - [ ] Conduct end-to-end integration testing of all features.
  - [ ] Polish UI animations and transitions for a smooth user experience.
  - [ ] Write unit and widget tests for critical logic and components.
  - [ ] Optimize Firestore rules and data queries for performance and security.

### Week 8: Deployment & Launch
- [ ] **Phase 8: Release Preparation**
  - [ ] Prepare app assets for release (app icons, splash screens).
  - [ ] Set up project for deployment on Firebase.
  - [ ] Configure Android and iOS projects for release builds.
  - [ ] Submit the app to Google Play Store and Apple App Store for review.
  - [ ] Plan for beta testing. 