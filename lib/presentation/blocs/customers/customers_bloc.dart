import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movilsurtitela/domain/usecases/get_customers.dart';
import 'package:movilsurtitela/domain/entities/cliente.dart';
import 'package:equatable/equatable.dart';

part 'customers_event.dart';
part 'customers_state.dart';

class CustomersBloc extends Bloc<CustomersEvent, CustomersState> {
  final GetCustomers getCustomers;

  CustomersBloc({required this.getCustomers}) : super(CustomersInitial()) {
    on<CustomersLoadRequested>(_onLoadRequested);
  }

  Future<void> _onLoadRequested(CustomersLoadRequested event, Emitter<CustomersState> emit) async {
    emit(CustomersLoading());
    try {
      final clientes = await getCustomers();
      emit(CustomersLoaded(clientes));
    } catch (e) {
      emit(CustomersError(e.toString()));
    }
  }
}