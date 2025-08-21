
# 📄 Product Requirements Document (PRD)

## App Name: **LPZip (엘피집)**

### LPG Price Comparison and Community-Driven Transparency App

---

## 1. 📌 Overviewf

**LPZip** is a mobile application built with Flutter that enables Korean households using LPG (liquefied petroleum gas) to transparently share and compare monthly LPG billing information. Through automated bill scanning and real-time visualization on a map, LPZip helps users make informed decisions about their gas providers by comparing unit prices per household type and location.

---

## 2. 🎯 Objectives

* Provide a **transparent and accessible platform** for LPG price comparison.
* Allow users to **upload LPG bills via OCR scanning** to contribute to community data.
* Use **map-based visualization** to show LPG prices per household type across regions.
* Encourage **data sharing** to crowdsource accurate gas pricing information.
* Promote **consumer awareness** and reduce information asymmetry in the LPG market.

---

## 3. 👥 Target Users

* Residential LPG users (apartments, detached houses, small commercial units) in Korea.
* Consumers seeking cheaper or more consistent LPG suppliers.
* Users who want to track their monthly LPG expenses and compare with neighbors.

---

## 4. 🧱 Technical Stack

| Layer              | Technology                                               |
| ------------------ | -------------------------------------------------------- |
| **Frontend**       | Flutter (cross-platform: iOS & Android)                  |
| **Backend**        | Firebase Functions (serverless logic)                    |
| **Authentication** | Firebase Authentication (with social login integrations) |
| **Database**       | Cloud Firestore                                          |
| **OCR Scanning**   | Google ML Kit / Kakao Vision API                         |
| **Maps**           | Naver Maps SDK for Mobile (Flutter plugin)               |
| **Push Alerts**    | Firebase Cloud Messaging (FCM)                           |
| **Charting**       | `fl_chart` or `syncfusion_flutter_charts`                |

---

## 5. ⚙️ Key Features

### 5.1 Onboarding & Authentication

* **Animated splash screen** with logo and slogan (fade-in, slide animation)
* **Social sign-in** (Kakao, Naver, Google, Apple) or mobile number login
* **First-time user flow**:

  * Agree to Terms of Service and Privacy Policy
  * Choose and validate a nickname (with duplicate check)
  * Select household type (apartment, single home, small commercial)

---

### 5.2 Bill Upload & Registration

* Users can optionally register their **monthly LPG bills**
* Bill scanning uses **OCR technology** to extract:

  * Unit price (₩ per m³)
  * Total usage and amount
  * Date of issue
* Users input or confirm their **home address**
* Bill registration enables access to full map comparison and analytics
* Monthly registration is encouraged with subtle **animation reminders**

---

### 5.3 Main Home Interface

* Displays:

  * Top 5 cheapest LPG providers (rotating every 4 seconds)
  * Price comparison chart (user’s home vs average in area)
  * Quick access to upload most recent bill
* Simple navigation bar (Home / Upload / Map / MyPage)
* Smart prompts for users who haven’t uploaded a bill recently

---

### 5.4 Map-Based Price Comparison

* Interactive **map UI** using **Naver Maps SDK**
* Each household shown as a speech bubble containing:

  * Unit price per m³
  * Household type and date of bill
* Clickable bubbles reveal:

  * Supplier name
  * Date of latest upload
  * Favorite button to save suppliers
* **Filters and categories**:

  * Home type
  * Region (city, district)
  * LPG provider
  * Favorites only
  * “My home” highlight toggle

---

### 5.5 MyPage (User Dashboard)

* Edit personal information (nickname, home type, address)
* Change password with secondary authentication
* View app’s privacy policy and terms of use
* Enable/disable notification types:

  * Price spikes
  * Bill reminders
  * New supplier entries
* Access to FAQ and customer support (in-app inquiry form)
* Account deletion option with confirmation flow

---

## 6. 🧭 User Flow Summary

| Stage             | User Action / System Response                                |
| ----------------- | ------------------------------------------------------------ |
| Launch App        | Splash animation → onboarding or login                       |
| Sign Up           | Choose method → nickname → house type                        |
| Upload Bill       | Take photo → OCR scan → extract data → confirm address       |
| View Home         | See price trends & supplier rankings → access chart/map      |
| Navigate Map      | View surrounding homes → filter by type, region, supplier    |
| Explore Suppliers | Click bubble → view supplier info → add to favorites         |
| Profile Settings  | Change settings, read policy, submit inquiry, manage account |

---

## 7. 🗓 Development Timeline (8 Weeks MVP)

| Week | Milestone                                                        |
| ---- | ---------------------------------------------------------------- |
| 1    | Wireframes, user stories, Figma design system                    |
| 2    | Authentication + Onboarding flow (Flutter + Firebase Auth)       |
| 3    | Bill registration screen + OCR logic integration                 |
| 4    | Home dashboard with provider rankings & price chart              |
| 5    | Naver Map integration + bubble overlays + filtering              |
| 6    | MyPage functionality + Notification toggle + FAQ                 |
| 7    | Integration testing, animation polish, backend rule optimization |
| 8    | Beta launch prep + Firebase deployment + App Store review setup  |

---

## 8. 📎 Future Enhancements (Post-MVP Ideas)

* Real-time crowd-based alerts for price surges
* AI recommendations for cheaper suppliers
* Supplier rating & review system
* Government or regional LPG subsidy info integration
* Widget for home screen gas price tracking

---

## ✅ Summary

**LPZip** empowers LPG users in Korea to share and compare real billing data in a clean, social, and data-driven environment. With a combination of Flutter's UI flexibility, Firebase's speed, and Naver's map accessibility, LPZip is positioned to become the go-to app for transparent and fair LPG pricing.
