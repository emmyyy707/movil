part of 'orders_bloc.dart';

abstract class OrdersEvent extends Equatable {
  const OrdersEvent();

  @override
  List<Object> get props => [];
}

class OrdersLoadRequested extends OrdersEvent {
  final Map<String, dynamic>? filters;

  const OrdersLoadRequested({this.filters});

  @override
  List<Object> get props => [filters ?? {}];
}

class OrdersStatusUpdateRequested extends OrdersEvent {
  final String orderId;
  final Map<String, dynamic> data;

  const OrdersStatusUpdateRequested(this.orderId, this.data);

  @override
  List<Object> get props => [orderId, data];
}
