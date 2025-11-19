# HelloBajar - E-Commerce App Technical Documentation

## Table of Contents
1. [Project Overview](#project-overview)
2. [Architecture Pattern](#architecture-pattern)
3. [Folder Structure](#folder-structure)
4. [Core Components](#core-components)
5. [Data Flow](#data-flow)
6. [Authentication Flow](#authentication-flow)
7. [State Management](#state-management)
8. [API Integration](#api-integration)
9. [Key Features](#key-features)
10. [Development Guidelines](#development-guidelines)

---

## Project Overview

**App Name**: HelloBajar  
**Purpose**: User-focused e-commerce application for browsing products, managing cart, and placing orders  
**Architecture**: Clean Architecture + Provider State Management  
**Technology Stack**:
- Flutter (UI Framework)
- Provider (State Management)
- Dio (HTTP Client)
- SharedPreferences (Local Storage)

---

## Architecture Pattern

HelloBajar follows **Clean Architecture** with three main layers:

### 1. **Presentation Layer** (`screens/` & `widgets/`)
- UI components and screens
- User interactions
- Displays data from providers

### 2. **Data Layer** (`data/`)
- Models (data structures)
- Repositories (data access abstraction)
- Services (API & local storage)

### 3. **Core Layer** (`core/`)
- Network configuration
- Constants
- Utilities
- Validators

```
User Interaction
       ↓
   Screens (Presentation)
       ↓
   Providers (State Management)
       ↓
   Repositories (Data Layer)
       ↓
   Services (API/Storage)
       ↓
   External API / Local DB
```

---

## Folder Structure in Detail

### `/core` - Core Infrastructure
```
core/
├── constants/
│   ├── api_constants.dart      # API base URLs, endpoints
│   ├── app_constants.dart      # App-wide constants
│   └── storage_keys.dart       # SharedPrefs keys
├── network/
│   └── dio_client.dart         # HTTP client configuration & interceptors
└── utils/
    ├── image_helper.dart       # Image handling utilities
    ├── json_utils.dart         # JSON parsing helpers
    └── validators.dart         # Form & input validators
```

**Purpose**: Provides foundational services and utilities used across the app.

---

### `/data` - Data Management Layer
```
data/
├── models/
│   ├── user_model.dart         # User profile structure
│   ├── product_model.dart      # Product information
│   ├── cart_item_model.dart    # Shopping cart item
│   ├── category_model.dart     # Product categories
│   └── order_model.dart        # Order information
├── repositories/
│   ├── auth_repository.dart    # Auth operations (login, register, etc.)
│   ├── product_repository.dart # Product browsing & search
│   ├── cart_repository.dart    # Cart management
│   └── order_repository.dart   # Order operations
└── services/
    └── storage_service.dart    # Local device storage (tokens, user data)
```

**Purpose**: 
- **Models**: Define data structures (JSON serializable)
- **Repositories**: Abstract data sources (API/local)
- **Services**: Handle API calls and local storage

---

### `/providers` - State Management
```
providers/
├── auth_provider.dart          # Authentication state (login, logout, session)
├── home_provider.dart          # Home screen state (banners, featured products)
├── product_provider.dart       # Product browsing state
├── cart_provider.dart          # Shopping cart state
└── order_provider.dart         # Orders & purchase history
```

**Purpose**: Manage app state using Provider pattern. Each provider handles specific domain logic.

---

### `/screens` - UI Layer
```
screens/
├── splash/
│   └── splash_screen.dart      # Initial app loading screen
├── auth/
│   ├── login_screen.dart       # User login
│   ├── register_screen.dart    # User registration
│   ├── forgot_password_screen.dart
│   ├── verify_otp_screen.dart
│   └── reset_password_screen.dart
├── main_shell.dart             # Bottom nav shell (cart, home, profile, etc.)
├── main/
│   ├── home/
│   │   └── home_screen.dart    # Main home page
│   ├── cart/
│   │   └── cart_screen.dart    # Shopping cart display
│   ├── profile/
│   │   ├── profile_screen.dart
│   │   └── edit_profile_screen.dart
│   ├── collections/
│   │   └── collections_screen.dart # Browse categories
│   └── ...
├── products/
│   ├── product_detail_screen.dart
│   └── category_products_screen.dart
├── order/
│   ├── orders_screen.dart      # Order history
│   └── order_detail_screen.dart
└── search/
    └── search_screen.dart      # Product search
```

---

### `/widgets` - Reusable UI Components
```
widgets/
├── app_bottom_nav.dart         # Bottom navigation bar
├── exit_wrapper.dart           # Exit confirmation wrapper
├── loading_view.dart           # Loading indicator
└── product/
    └── product_card.dart       # Product card widget
```

---

### `/theme` - UI Styling
```
theme/
└── app_text_styles.dart        # Typography (fonts, sizes, weights)
```

---

## Core Components Explained

### 1. **DioClient** (`core/network/dio_client.dart`)
```dart
Purpose: HTTP client setup with interceptors
Features:
- Base URL configuration
- Token management interceptors
- Request/response logging
- Error handling
```

### 2. **StorageService** (`data/services/storage_service.dart`)
```dart
Purpose: Local device storage wrapper
Handles:
- Saving/retrieving JWT tokens
- Saving user profile data
- Caching preferences
- Login state management
```

### 3. **Repositories** (`data/repositories/`)
```dart
Purpose: Abstract API calls from UI layer
Example flow:
LoginScreen → AuthProvider → AuthRepository → DioClient → Backend API
```

### 4. **Providers** (`providers/`)
```dart
Purpose: State management using Provider pattern
Each provider:
- Manages domain-specific state
- Calls repositories for data
- Notifies listeners when data changes
- Handles loading & error states
```

---

## Data Flow

### Complete Request-Response Flow

```
┌─────────────────────────────────────────────────────┐
│          USER INTERACTION (Screen)                  │
│  Example: User taps "Login" button                  │
└────────────────┬────────────────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────────────────┐
│          PROVIDER (State Management)                │
│  Example: context.read<AuthProvider>().login()      │
│  - Sets loading = true                              │
│  - Calls repository method                          │
└────────────────┬────────────────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────────────────┐
│          REPOSITORY (Data Access)                   │
│  Example: AuthRepository.login(email, password)     │
│  - Prepares request data                            │
│  - Calls API service                                │
│  - Handles response mapping                         │
└────────────────┬────────────────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────────────────┐
│          DIO CLIENT (HTTP Client)                   │
│  - Adds auth token to headers                       │
│  - Makes HTTP request                               │
│  - Receives response                                │
└────────────────┬────────────────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────────────────┐
│          BACKEND API                                │
│  - Processes request                                │
│  - Returns JSON response                            │
└────────────────┬────────────────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────────────────┐
│          RESPONSE MAPPING                           │
│  - Convert JSON to Model                            │
│  - Handle errors                                    │
└────────────────┬────────────────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────────────────┐
│          STORAGE SERVICE                            │
│  - Save tokens/user data locally                    │
└────────────────┬────────────────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────────────────┐
│          PROVIDER UPDATE                            │
│  - Update state                                     │
│  - Set loading = false                              │
│  - notifyListeners()                                │
└────────────────┬────────────────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────────────────┐
│          UI REBUILD                                 │
│  - Widget rebuilds with new state                   │
│  - Displays result or error                         │
└─────────────────────────────────────────────────────┘
```

---

## Authentication Flow

### Login Process

```
1. User enters email & password → Login Screen
   │
2. Screen validates inputs using Validators.email & Validators.password
   │
3. Calls AuthProvider.login(email, password)
   │
4. AuthProvider calls AuthRepository.login()
   │
5. AuthRepository makes POST /api/auth/login request via DioClient
   │
6. Backend returns: { success: true, access_token: "...", refresh_token: "...", user: {...} }
   │
7. AuthRepository returns response to Provider
   │
8. AuthProvider:
   ├─ Saves tokens using StorageService.saveTokens()
   ├─ Saves user data using StorageService.saveUser()
   ├─ Sets _isAuthenticated = true
   ├─ notifyListeners()
   │
9. LoginScreen checks response:
   ├─ If success: Navigator.pushNamedAndRemoveUntil('/mainshellscreen')
   └─ If failed: Show error

10. DioClient interceptor automatically adds token to future requests:
    Authorization: Bearer {access_token}
```

### Logout Process

```
1. User taps "Logout" → Profile Screen
   │
2. Calls AuthProvider.logout()
   │
3. AuthProvider:
   ├─ Calls StorageService.clearTokens()
   ├─ Clears user data (_user = null)
   ├─ Sets _isAuthenticated = false
   ├─ notifyListeners()
   │
4. Navigation checks _isAuthenticated and routes to LoginScreen
```

---

## State Management (Provider Pattern)

### How Providers Work

```dart
// 1. Define State in Provider
class AuthProvider extends ChangeNotifier {
  bool _isAuthenticated = false;
  
  // 2. Expose state via getter
  bool get isAuthenticated => _isAuthenticated;
  
  // 3. Update state
  Future<void> login() async {
    _isAuthenticated = true;
    notifyListeners(); // Rebuild listeners
  }
}

// 3. Use in UI
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Watch: rebuilds when state changes
    final auth = context.watch<AuthProvider>();
    
    if (auth.isAuthenticated) {
      return HomeScreen();
    }
    return LoginForm();
  }
}

// 4. Modify state
final auth = context.read<AuthProvider>();
await auth.login(email, password);
```

### Provider Lifecycle

```
Provider Initialization (main.dart/app.dart)
        │
        ▼
App Loads
        │
        ├─ Create Provider instances
        ├─ Initialize state
        └─ Make available via MultiProvider
        │
        ▼
Screen Renders
        │
        ├─ context.watch<Provider>() → Listen for changes
        └─ context.read<Provider>() → Get reference
        │
        ▼
State Updates
        │
        ├─ Provider method called
        ├─ notifyListeners()
        └─ All watching widgets rebuild
        │
        ▼
App Closes
        │
        └─ Providers cleanup (dispose if needed)
```

---

## API Integration

### API Call Flow (Product Example)

```dart
// 1. Screen/UI
class ProductDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final product = context.watch<ProductProvider>();
    
    return FutureBuilder(
      future: product.fetchProductDetail(productId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LoadingView();
        }
        return ProductView(product.currentProduct);
      },
    );
  }
}

// 2. Provider (State Management)
class ProductProvider extends ChangeNotifier {
  ProductRepository _repository = ProductRepository();
  
  Future<void> fetchProductDetail(String id) async {
    try {
      final product = await _repository.getProductDetail(id);
      _currentProduct = product;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
  }
}

// 3. Repository (Data Access)
class ProductRepository {
  Future<ProductModel> getProductDetail(String id) async {
    final response = await DioClient.get('/products/$id');
    return ProductModel.fromJson(response.data);
  }
}

// 4. DioClient (HTTP)
class DioClient {
  static Future<Response> get(String endpoint) {
    return _dio.get('$BASE_URL$endpoint');
    // Interceptor automatically adds: Authorization: Bearer {token}
  }
}
```

---

## Key Features & Implementation

### 1. **Authentication**
- **Files**: `auth_provider.dart`, `auth_repository.dart`, `login_screen.dart`
- **Flow**: Email/Password → Backend → Token Storage → Auto-Login next session
- **Token Management**: DioClient interceptor adds token to all requests

### 2. **Product Browsing**
- **Files**: `product_provider.dart`, `product_repository.dart`, `home_screen.dart`
- **Features**: 
  - Browse all products
  - Filter by category
  - Search functionality
  - Product details with reviews

### 3. **Shopping Cart**
- **Files**: `cart_provider.dart`, `cart_repository.dart`, `cart_screen.dart`
- **Features**:
  - Add/remove items
  - Update quantities
  - Calculate total price
  - Persistent storage

### 4. **Orders**
- **Files**: `order_provider.dart`, `order_repository.dart`, `orders_screen.dart`
- **Features**:
  - Place orders from cart
  - View order history
  - Track order status
  - Order details

### 5. **User Profile**
- **Files**: `profile_screen.dart`, `edit_profile_screen.dart`
- **Features**:
  - View user info
  - Edit profile
  - Change password
  - Logout

---

## Development Guidelines

### Adding a New Feature

#### Step 1: Create Model (`data/models/`)
```dart
class NewFeatureModel {
  final String id;
  final String name;
  
  NewFeatureModel({required this.id, required this.name});
  
  factory NewFeatureModel.fromJson(Map<String, dynamic> json) {
    return NewFeatureModel(
      id: json['id'],
      name: json['name'],
    );
  }
}
```

#### Step 2: Create Repository (`data/repositories/`)
```dart
class NewFeatureRepository {
  Future<List<NewFeatureModel>> getItems() async {
    final response = await DioClient.get('/new-feature');
    return (response.data as List)
        .map((e) => NewFeatureModel.fromJson(e))
        .toList();
  }
}
```

#### Step 3: Create Provider (`providers/`)
```dart
class NewFeatureProvider extends ChangeNotifier {
  final NewFeatureRepository _repository = NewFeatureRepository();
  
  List<NewFeatureModel> _items = [];
  bool _loading = false;
  String? _error;
  
  List<NewFeatureModel> get items => _items;
  bool get loading => _loading;
  String? get error => _error;
  
  Future<void> fetchItems() async {
    _loading = true;
    notifyListeners();
    
    try {
      _items = await _repository.getItems();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
```

#### Step 4: Create Screen/Widget (`screens/`)
```dart
class NewFeatureScreen extends StatefulWidget {
  @override
  State<NewFeatureScreen> createState() => _NewFeatureScreenState();
}

class _NewFeatureScreenState extends State<NewFeatureScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NewFeatureProvider>().fetchItems();
  }
  
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewFeatureProvider>();
    
    if (provider.loading) return LoadingView();
    if (provider.error != null) return ErrorWidget(error: provider.error);
    
    return ListView.builder(
      itemCount: provider.items.length,
      itemBuilder: (context, index) {
        final item = provider.items[index];
        return ListTile(title: Text(item.name));
      },
    );
  }
}
```

#### Step 5: Add Route (`app.dart` or `route_generator.dart`)
```dart
// In route configuration
case '/new-feature':
  return MaterialPageRoute(builder: (_) => const NewFeatureScreen());
```

#### Step 6: Register Provider (`main.dart`)
```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => NewFeatureProvider()),
    // ... other providers
  ],
  child: const MyApp(),
)
```

---

### Best Practices

#### 1. **Error Handling**
```dart
try {
  final data = await repository.fetch();
  _data = data;
} catch (e) {
  _error = e.toString();
} finally {
  _loading = false;
  notifyListeners();
}
```

#### 2. **Loading States**
```dart
// Always set loading before async operation
_loading = true;
notifyListeners();

try {
  // ... async work
} finally {
  _loading = false;
  notifyListeners();
}
```

#### 3. **Dispose Controllers**
```dart
@override
void dispose() {
  _emailController.dispose();
  _passwordController.dispose();
  super.dispose();
}
```

#### 4. **Validate Input**
```dart
if (!_formKey.currentState!.validate()) {
  return; // Validation failed
}
// Proceed with submission
```

#### 5. **Use Constants**
```dart
// Good
const appName = 'HelloBajar';
final timeout = Duration(seconds: 30);

// Avoid
Navigator.pushNamed(context, 'login'); // Use routes from constants
```

---

## Common Issues & Solutions

### Issue 1: Blank Screen After Login
**Cause**: Route doesn't exist or navigation logic error

**Solution**:
```dart
// Ensure route exists in app.dart
if (loginSuccess) {
  Navigator.of(context).pushNamedAndRemoveUntil(
    '/mainshellscreen', // Route must exist
    (route) => false,
  );
}
```

### Issue 2: Token Not Sent in Requests
**Cause**: Interceptor not properly configured

**Solution**: Check `DioClient` interceptor:
```dart
_dio.interceptors.add(InterceptorsWrapper(
  onRequest: (options, handler) {
    final token = storage.getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    return handler.next(options);
  },
));
```

### Issue 3: Provider Not Updating UI
**Cause**: Forgot to call `notifyListeners()`

**Solution**:
```dart
_state = newValue;
notifyListeners(); // Don't forget this!
```

---

## Testing Structure

### Unit Tests (`test/unit/`)
Test providers, repositories, validators in isolation

### Widget Tests (`test/widget/`)
Test individual screens and widgets

### Integration Tests (`test/integration/`)
Test complete user flows

---

## Deployment Checklist

- [ ] All API endpoints configured in `api_constants.dart`
- [ ] Base URL points to production backend
- [ ] Token expiration handling implemented
- [ ] Error messages user-friendly
- [ ] Loading indicators show for all async operations
- [ ] No debug prints in production code
- [ ] All screens tested
- [ ] Bottom navigation working correctly
- [ ] Exit wrapper implemented for main screens
- [ ] Splash screen loads before auth check

---

## Glossary

| Term | Definition |
|------|-----------|
| **Provider** | State management solution that notifies listeners of changes |
| **Repository** | Data access layer that abstracts API/storage from UI |
| **Model** | Data structure that maps to API response |
| **Interceptor** | Middleware that intercepts HTTP requests/responses |
| **notifyListeners()** | Method to broadcast state changes to all listeners |
| **context.watch()** | Listen to provider changes; rebuilds widget |
| **context.read()** | Get provider instance without listening |
| **DioClient** | HTTP client wrapper with base URL and interceptors |

---

## Resources & References

- [Provider Documentation](https://pub.dev/packages/provider)
- [Dio HTTP Client](https://pub.dev/packages/dio)
- [SharedPreferences](https://pub.dev/packages/shared_preferences)
- [Clean Architecture](https://resocoder.com/flutter-clean-architecture)

---

**Document Version**: 1.3  
**Last Updated**: November 2025  
**Author**: Niranjan Dahal