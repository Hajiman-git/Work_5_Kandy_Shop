enum OrderStatus {
  pending,
  inProgress,
  completed,
  cancelled;

  @override
  String toString() {
    switch (this) {
      case OrderStatus.pending:
        return 'Ожидает';
      case OrderStatus.inProgress:
        return 'В процессе';
      case OrderStatus.completed:
        return 'Выполнен';
      case OrderStatus.cancelled:
        return 'Отменён';
    }
  }

  static OrderStatus fromString(String value) {
    switch (value) {
      case 'Ожидает':
        return OrderStatus.pending;
      case 'В процессе':
        return OrderStatus.inProgress;
      case 'Выполнен':
        return OrderStatus.completed;
      case 'Отменён':
        return OrderStatus.cancelled;
      default:
        return OrderStatus.pending;
    }
  }
}