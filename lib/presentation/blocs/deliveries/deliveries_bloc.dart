import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movilsurtitela/domain/usecases/get_deliveries.dart';
import 'package:movilsurtitela/domain/entities/domicilio.dart';
import 'package:equatable/equatable.dart';

part 'deliveries_event.dart';
part 'deliveries_state.dart';

class DeliveriesBloc extends Bloc<DeliveriesEvent, DeliveriesState> {
  final GetDeliveries getDeliveries;

  DeliveriesBloc({required this.getDeliveries}) : super(DeliveriesInitial()) {
    on<DeliveriesLoadRequested>(_onLoadRequested);
  }

  Future<void> _onLoadRequested(DeliveriesLoadRequested event, Emitter<DeliveriesState> emit) async {
    emit(DeliveriesLoading());
    try {
      final domicilios = await getDeliveries(filters: event.filters);
      emit(DeliveriesLoaded(domicilios));
    } catch (e) {
      emit(DeliveriesError(e.toString()));
    }
  }
}