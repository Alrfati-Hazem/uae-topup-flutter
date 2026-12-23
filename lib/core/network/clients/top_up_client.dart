import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import '../../../features/account/data/models/responses/user_response.dart';
import '../../../features/auth/data/models/requests/sign_in_request.dart';
import '../../../features/auth/data/models/responses/session_response.dart';
import '../../../features/beneficiaries/data/models/requests/add_beneficiary_request.dart';
import '../../../features/beneficiaries/data/models/responses/beneficiary_response.dart';
import '../../../features/top_up/data/models/requests/top_up_request.dart';
import '../../../features/top_up/data/models/responses/top_up_options_response.dart';
import '../../../features/top_up/data/models/responses/top_up_receipt_response.dart';
import '../../../features/top_up/data/models/responses/transaction_response.dart';
import '../api_constants.dart';
import '../api_response.dart';

part 'top_up_client.g.dart';

@RestApi()
abstract class TopUpClient {
  factory TopUpClient(Dio dio, {String? baseUrl}) = _TopUpClient;

  @POST(ApiEndpoints.login)
  Future<ApiResponse<SessionResponse>> signIn(@Body() SignInRequest request);

  @GET(ApiEndpoints.me)
  Future<ApiResponse<UserResponse>> getMe();

  @GET(ApiEndpoints.beneficiaries)
  Future<ApiResponse<List<BeneficiaryResponse>>> getBeneficiaries();

  @POST(ApiEndpoints.beneficiaries)
  Future<ApiResponse<BeneficiaryResponse>> addBeneficiary(
    @Body() AddBeneficiaryRequest request,
  );

  @DELETE(ApiEndpoints.beneficiaryById)
  Future<ApiResponse<BeneficiaryResponse>> removeBeneficiary(
    @Path('id') String beneficiaryId,
  );

  @GET(ApiEndpoints.topUpOptions)
  Future<ApiResponse<TopUpOptionsResponse>> getTopUpOptions();

  @POST(ApiEndpoints.topUps)
  Future<ApiResponse<TopUpReceiptResponse>> topUp(
    @Header(ApiHeaders.idempotencyKey) String idempotencyKey,
    @Body() TopUpRequest request,
  );

  @GET(ApiEndpoints.transactions)
  Future<ApiResponse<List<TransactionResponse>>> getTransactions(
    @Query('page') int page,
    @Query('limit') int limit,
  );
}
