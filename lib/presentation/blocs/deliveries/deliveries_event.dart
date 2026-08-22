part of 'deliveries_bloc.dart';

abstract class DeliveriesEvent extends Equatable {
  const DeliveriesEvent();

  @override
  List<Object> get props => [];
}

class DeliveriesLoadRequested extends DeliveriesEvent {
  final Map<String, dynamic>? filters;

  const DeliveriesLoadRequested({this.filters});

  @override
  List<Object> get props => [filters ?? {}];
}
