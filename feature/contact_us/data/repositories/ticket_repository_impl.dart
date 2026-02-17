import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/contact_us/data/datasources/remote_ticket_data_source.dart';
import 'package:app_name/feature/contact_us/data/models/ticket_response_model.dart';
import 'package:app_name/feature/contact_us/domain/repositories/ticket_repository.dart' hide BodyMap;
import 'package:flutter_riverpod/flutter_riverpod.dart';


final ticketRepositoryProvider = Provider<TicketRepository>((ref) {
  return TicketRepositoryImpl(
    remoteDataSource: ref.read(remoteTicketDataSourceProvider),
  );
});


class TicketRepositoryImpl implements TicketRepository {
  final RemoteTicketDataSource _remoteDataSource;

  TicketRepositoryImpl({required RemoteTicketDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

 
  @override
  DataResponse<TicketResponseModel> createTicket(BodyMap body) async {
   

    return _remoteDataSource.createTicket(body);
  }
}