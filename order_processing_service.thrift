namespace java com.example.order
namespace py order_service

// Типы данных для заказа
struct OrderItem {
  1: i32 productId,
  2: i32 quantity,
  3: double price
}

struct Order {
  1: i32 orderId,
  2: list<OrderItem> items,
  3: string customerEmail,
  4: double totalAmount,
  5: string status
}

// Исключение для ошибок
exception OrderException {
  1: string message
}

// Сервис для обработки заказов
service OrderService {
  // Создать новый заказ
  Order createOrder(1: list<OrderItem> items, 2: string customerEmail) throws (1: OrderException ex),

  // Получить информацию о заказе
  Order getOrder(1: i32 orderId) throws (1: OrderException ex),

  // Обновить статус заказа
  bool updateOrderStatus(1: i32 orderId, 2: string status) throws (1: OrderException ex),

  // Получить все заказы клиента
  list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex)
}