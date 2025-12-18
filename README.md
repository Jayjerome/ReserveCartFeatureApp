Limited Stock Cart Feature
Overview

This Flutter application implements a Limited Stock feature where high-demand products added to the cart are reserved for a limited time. If the user does not check out within the reservation period, the product is automatically removed from the cart.

The UI displays a real-time countdown for each reserved item, and all data is persisted securely so that timers survive app restarts.

Architecture

Clean Architecture / Layered Design:

Presentation Layer: CartController handles cart state, reactive timers, and UI updates.

Domain Layer: Use Cases encapsulate all business logic. Examples:

GetCartUseCase

AddToCartUseCase

DeleteFromCartUseCase

Data Layer:

CartRepository defines operations for adding, deleting, and retrieving cart items.

CartRepositoryImplementation delegates to a CartDataSource (either LocalCartDataSource using FlutterSecureStorage or a remote data source).

Dependency Injection:

GetIt + injectable for lazy singleton registration of controllers, use cases, repositories, and data sources.

Reactive UI with GetX:

Each cart item has an RxInt tracking remaining seconds.

UI widgets (Obx) rebuild automatically when RxInt values update.

Add/Remove buttons update reactively without setState().

Time Synchronization

Each cart item stores a reservedUntil DateTime.

A single periodic Timer in CartController ticks every second:

Computes remaining seconds for each item.

Updates the reactive RxInt for UI display.

Automatically removes expired items from the cart.

When loading cart items from storage, remainingTimes is populated by comparing reservedUntil with the current time.

Scalability

Supports 100+ items with individual timers efficiently:

Reactive seconds per item allow UI to rebuild only affected widgets.

Single global ticker avoids creating a Timer per item.

Optional optimization: For very large carts or paginated lists, update only visible items in the ticker; schedule removal in the background.

Adding a remote data source is seamless — repository abstraction allows switching between LocalCartDataSource and RemoteCartDataSource.

Features

Add/remove products to/from the cart.

Per-item countdown timers visible in the cart.

Automatic removal of expired items.

Secure persistence using FlutterSecureStorage.

Lazy initialization of controllers using GetX.

Clean Architecture with Use Case → Repository → Data Source flow.