import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movilsurtitela/domain/usecases/get_catalog.dart';
import 'package:movilsurtitela/domain/entities/producto.dart';
import 'package:equatable/equatable.dart';

part 'catalog_event.dart';
part 'catalog_state.dart';

class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  final GetCatalog getCatalog;

  CatalogBloc({required this.getCatalog}) : super(CatalogInitial()) {
    on<CatalogLoadRequested>(_onLoadRequested);
    on<CatalogSearchRequested>(_onSearchRequested);
  }

  Future<void> _onLoadRequested(CatalogLoadRequested event, Emitter<CatalogState> emit) async {
    emit(CatalogLoading());
    try {
      final productos = await getCatalog(filters: event.filters);
      emit(CatalogLoaded(productos));
    } catch (e) {
      emit(CatalogError(e.toString()));
    }
  }

  Future<void> _onSearchRequested(CatalogSearchRequested event, Emitter<CatalogState> emit) async {
    emit(CatalogLoading());
    try {
      final productos = await getCatalog(filters: {'search': event.query});
      emit(CatalogLoaded(productos));
    } catch (e) {
      emit(CatalogError(e.toString()));
    }
  }
}