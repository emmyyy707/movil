import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movilsurtitela/domain/usecases/get_orders.dart';
import 'package:movilsurtitela/domain/entities/pedido.dart';
import 'package:equatable/equatable.dart';

part 'orders_event.dart';
part 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final GetOrders getOrders;

  OrdersBloc({required this.getOrders}) : super(OrdersInitial()) {
    on<OrdersLoadRequested>(_onLoadRequested);
  }

  Future<void> _onLoadRequested(OrdersLoadRequested event, Emitter<OrdersState> emit) async {
    emit(OrdersLoading());
    try {
      final pedidos = await getOrders(filters: event.filters);
      emit(OrdersLoaded(pedidos));
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }
}