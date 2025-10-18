// Order Processing Service Definition
namespace java com.example.order
namespace py order_service
namespace cpp order_service

// Product definition
struct Product {
  1: i32 id,
  2: string name,
  3: double price,
  4: i32 quantity
}

// Address definition
struct Address {
  1: string street,
  2: string city,
  3: string state,
  4: string zipCode,
  5: string country
}

// Order item definition
struct OrderItem {
  1: i32 productId,
  2: string productName,
  3: double unitPrice,
  4: i32 quantity,
  5: double totalPrice
}

// Order definition
struct Order {
  1: i64 orderId,
  2: i64 userId,
  3: list<OrderItem> items,
  4: Address shippingAddress,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt,
  8: i64 updatedAt
}

// Request for creating an order
struct CreateOrderRequest {
  1: i64 userId,
  2: list<i32> productIds,
  3: list<i32> quantities,
  4: Address shippingAddress
}

// Response for creating an order
struct CreateOrderResponse {
  1: bool success,
  2: i64 orderId,
  3: string message,
  4: Order order
}

// Request for getting an order
struct GetOrderRequest {
  1: i64 orderId
}

// Response for getting an order
struct GetOrderResponse {
  1: bool success,
  2: Order order,
  3: string message
}

// Exception for order processing
exception OrderException {
  1: string message,
  2: i32 errorCode
}

// Main service definition
service OrderService {
  // Create a new order
  CreateOrderResponse createOrder(1: CreateOrderRequest request) throws (1: OrderException ex),

  // Get an existing order by ID
  GetOrderResponse getOrder(1: GetOrderRequest request) throws (1: OrderException ex),

  // Update order status
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),

  // Cancel an order
  bool cancelOrder(1: i64 orderId) throws (1: OrderException ex),

  // List orders for a user
  list<Order> getUserOrders(1: i64 userId) throws (1: OrderException ex)
}