import 'package:movilsurtitela/domain/entities/cliente.dart';
import 'package:movilsurtitela/domain/repositories/customers_repository.dart';

class GetCustomers {
  final CustomersRepository customersRepository;

  GetCustomers(this.customersRepository);

  Future<List<Cliente>> call() async {
    return await customersRepository.getCustomers();
  }
}
