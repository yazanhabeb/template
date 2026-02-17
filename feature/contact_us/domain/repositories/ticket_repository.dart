import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/contact_us/data/models/ticket_response_model.dart';

typedef BodyMap = Map<String, dynamic>;

abstract class TicketRepository {
  DataResponse<TicketResponseModel> createTicket(BodyMap body);

  // DataResponse<TicketResponseModel> getTicketDetails(String ticketId);
}
