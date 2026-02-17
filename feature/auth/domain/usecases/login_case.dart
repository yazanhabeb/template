import 'package:app_name/core/network/models/base_models.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/auth/domain/repositories/auth_repository.dart';
import 'package:app_name/core/use_case.dart';

class LoginUseCase
    implements UseCase<BaseResponseModel<AuthResponseModel>, BodyMap> {
  final AuthRepository authRepository;

  LoginUseCase({required this.authRepository});

  @override
  DataResponse<AuthResponseModel> call(BodyMap params) async {
    return authRepository.login(params);
  }
}

class NoResponse {}

/*
  final PaginationStateModel<AddressModel> addressData;

 Future<void> _getAddress(
      GetAddressEvent event, Emitter<AddressState> emit) async {
    await state.addressData.eventFunction(
      futureFunction: (page) => _getAddressUseCase(GetAddressParams(
        page: page,
        regionId: event.regionId,
      )),
      copyWithFuncion: (newState) => emit(state.copyWith(
        addressData: newState,
      )),
      getData: (data) => data.data ?? [],
      getPerPage: (data) => data.meta!.perPage!,
      isReload: event.isReload,
    );
  }

 addressData.builder(
                    onTapRetry: () {
                      getIt<AddressBloc>().add(
                        GetAddressEvent(
                          isReload: true,
                          regionId: region?.id,
                        ),
                      );
                    },
                    successWidet: () => ListView.builder(
                      padding: const EdgeInsets.only(bottom: 40),
                      shrinkWrap: true,
                      itemCount: state.addressData.listLength(1),
                      itemBuilder: (_, index) {
                        if (state.addressData.length == index) {
                          getIt<AddressBloc>().add(
                            GetAddressEvent(
                              regionId: region?.id,
                            ),
                          );
                          return const CircularProgressIndicator();
                        }
                        final address = state.addressData[index];
                        return SizedBox(
                          height: 8.h,
                          child: Toggler(
                            onTap: () {
                              getIt<AddressBloc>().add(
                                SelectAddressEvent(address: address),
                              );
                            },
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                RoundedContainer(
                                  borderRadius: const BorderRadius.only(),
                                  width: 100.w,
                                  height: 7.h,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  color: AppColors.white,
                                  child: Row(
                                    children: [
                                      Expanded(
                                          child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            address.address!,
                                            style: AppStyle.headlineExtraSmall
                                                .copyWith(
                                                    color: AppColors.primary),
                                          ),
                                          Text(
                                            "${address.region?.name ?? ""} ,${address.region?.city?.name ?? ""}",
                                            style: AppStyle.s13w400.copyWith(
                                                color: AppColors.greyColorText),
                                          ),
                                        ],
                                      )),
                                      const Icon(Icons.more_vert_rounded,
                                          color: AppColors.primary, size: 33)
                                    ],
                                  ),
                                ),
                                if (state.selectAddress?.id == address.id)
                                  Positioned(
                                      child: Container(
                                    height: 8.h,
                                    width: 100.w,
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(.4),
                                      border: Border.all(
                                          color: AppColors.primary, width: 1.5),
                                    ),
                                  ))
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  )
*/
