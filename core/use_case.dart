import 'package:app_name/core/network/typedef.dart';
import 'package:dartz/dartz.dart';

//abstract class UseCase<Type, Params> {
//DataResponse<Type> call(Params params);
//}

abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>>? call(Params params);
}

mixin Params {
  BodyMap getBody() => {};

  QueryParams getParams() => {};
}

class NoParams with Params {}
