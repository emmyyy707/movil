part of 'catalog_bloc.dart';

abstract class CatalogEvent extends Equatable {
  const CatalogEvent();

  @override
  List<Object> get props => [];
}

class CatalogLoadRequested extends CatalogEvent {
  final Map<String, dynamic>? filters;

  const CatalogLoadRequested({this.filters});

  @override
  List<Object> get props => [filters ?? {}];
}

class CatalogSearchRequested extends CatalogEvent {
  final String query;

  const CatalogSearchRequested(this.query);

  @override
  List<Object> get props => [query];
}
