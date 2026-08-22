part of 'deliveries_bloc.dart';

abstract class DeliveriesState extends Equatable {
  const DeliveriesState();

  @override
  List<Object> get props => [];
}

class DeliveriesInitial extends DeliveriesState {}

class DeliveriesLoading extends DeliveriesState {}

class DeliveriesLoaded extends DeliveriesState {
  final List<Domicilio> domicilios;

  const DeliveriesLoaded(this.domicilios);

  @override
  List<Object> get props => [domicilios];
}

class DeliveriesError extends DeliveriesState {
  final String message;

  const DeliveriesError(this.message);

  @override
  List<Object> get props => [message];
}
