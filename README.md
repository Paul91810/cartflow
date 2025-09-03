#  ShopEase

A Flutter e-commerce sample app with **Provider state management**, **Hive local storage**, and **Dio API calls**.  
Supports **offline mode**, **cart persistence**, **localization (English + Malayalam)**, and **responsive UI** for mobile & tablet.

---

##  Architecture

The app follows **MVVM (Model-View-ViewModel)** with a repository layer:

- **Data Layer**
  - `models/` → `ProductModel`, `CartItemModel`
  - `services/` → `ApiService` (Dio client), `ProductService`
  - `repositories/` → `ProductRepository` (fetches data, caches to Hive)

- **ViewModels (Providers)**
  - `ProductViewModel` → fetches product list, manages loading/error state
  - `CartViewModel` → manages cart, quantity, price, persistence in Hive

- **UI Layer (Views)**
  - `home_page.dart` → product grid
  - `product_detail_page.dart` → full product details
  - `cart_page.dart` → cart with +/−, delete, total
  - Widgets → reusable components like `CartIconWithBadge`

---

##  Libraries Used

| Package | Why |
|---------|-----|
| **provider** | State management (simpler than BLoC, reactive updates) |
| **dio** | REST API client, handles interceptors, logging |
| **hive** | Lightweight NoSQL DB for offline cache & cart persistence |
| **connectivity_plus** | Detects internet connectivity for offline support |
| **flutter_localizations + intl** | Localization (English + Malayalam) |
| **flutter_test** | Unit testing (cart logic, price calculation) |

---

##  Features

- Product list from [FakeStore API](https://fakestoreapi.com/products)
- Responsive grid (2 columns on mobile, 4 on tablet)
- Product detail screen with image, description, price, rating
- Add to Cart / Already in Cart state
- Cart with:
  - Quantity controls (+ / −)
  - Delete button
  - Snackbar warning if trying to go below 1
  - Total price calculation
- Offline support:
  - Uses Hive cache if API/network fails
- Localization:
  - English + Malayalam
- Animations:
  - Page transitions
  - Animated cart badge count
  - Smooth quantity updates

---

 How to Run

1. **Clone repo**
   ```bash
   git clone https://github.com/your-username/shopease.git
   cd shopease
flutter pub get
flutter run
