import 'package:app_name/core/network/api_variables.dart';
import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/network/api_client.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/contact_us/data/models/ticket_response_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart'; //   FormData

final remoteTicketDataSourceProvider = Provider<RemoteTicketDataSource>((ref) {
  return RemoteTicketDataSource(apiClient: ref.read(apiClientProvider));
});

// -------------------------------------------------------------
// 2.    (DataSource Class)
// -------------------------------------------------------------

class RemoteTicketDataSource with HandlingApiManager {
  final ApiClient _apiClient;

  RemoteTicketDataSource({required ApiClient apiClient})
      : _apiClient = apiClient;

  //     (POST Request)
  // -------------------------------------------------------------
  DataResponse<TicketResponseModel> createTicket(BodyMap body) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.post(
        ApiVariables.createTicket(),
        data: body,
      ),
       jsonConvert: ticketResponseModelFromJson,
    );
  }
}
