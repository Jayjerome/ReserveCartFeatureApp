Limited Stock Cart Feature
Overview

This Flutter application implements a Limited Stock feature for high-demand products. When a user adds a product to the cart, it is reserved for a limited time. If the user does not check out within the reservation period, the product is automatically removed from the cart.

The UI displays a real-time countdown for each reserved item. All data is persisted securely to survive app restarts and handle varied network conditions.

Architecture
1️⃣ Layered / Clean Architecture

The project follows a Clean Architecture approach with three main layers:

Presentation Layer

CartController manages cart state, countdown timers, and UI updates.

Uses GetX for reactive state management (RxList, RxInt).

Handles per-item countdown timers and automatic removal when time expires.

Domain Layer

Encapsulates business logic in Use Cases:

GetCartUseCase retrieves cart items.

AddToCartUseCase adds a product to the cart and sets its reservation timer.

DeleteFromCartUseCase removes expired or manually deleted items.

Keeps business rules isolated from UI or storage concerns.

Data Layer

Repository Pattern: CartRepository abstracts data operations.

Data Sources:

LocalCartDataSource persists items securely using FlutterSecureStorage.

RemoteCartDataSource can be added for network-backed storage.

The repository allows switching between local and remote sources without affecting the domain or presentation layer.

2️⃣ Data Flow

User adds a product → CartController.addProduct()

Controller calls AddToCartUseCase → passes item to CartRepository

Repository delegates to the appropriate CartDataSource → stores item locally or remotely

Controller updates RxList<CartModel> and remainingTimes for reactive countdowns

UI reacts via Obx → button states, countdown timers, and automatic removal

3️⃣ State Synchronization

Reactive variables (RxList, RxInt) ensure automatic UI updates without setState().

Each cart item has an RxInt in remainingTimes tracking seconds left.

A single periodic Timer in CartController ticks every second:

Updates remaining seconds for all active items.

Automatically removes expired items.

On app restart, cart items are loaded from secure storage, and remainingTimes is recalculated based on each item’s reservedUntil.

4️⃣ Handling Mobile Constraints

Performance: Single global ticker avoids creating 100+ timers.

Persistence: FlutterSecureStorage ensures cart survives app restarts.

Network variability: Repository abstraction allows seamless switching between local and remote data sources.

UI efficiency: Using Obx per item prevents unnecessary rebuilds even with 100+ cart items.

Pagination: Works with paginated lists — new items added to the cart dynamically populate remainingTimes and are automatically picked up by the ticker.

5️⃣ Scalability

Designed for 100+ items in the cart with individual timers.

Reactive timers and a single global ticker ensure minimal CPU usage.

Only visible items can optionally be updated each second for extremely large lists.

Scheduled removal ensures expired items are cleared automatically, maintaining cart consistency.

6️⃣ Features

Add/remove products to/from the cart.

Per-item countdown timers visible in the cart.

Automatic removal of expired items.

Secure persistence using FlutterSecureStorage.

Lazy initialization of controllers using GetX.

Clean Architecture: Use Case → Repository → Data Source flow.

7️⃣ How to Run

Clone the repository.

Run flutter pub get.

Ensure flutter_secure_storage is added for secure storage.

Run flutter run on a device or emulator.