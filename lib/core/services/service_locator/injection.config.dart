// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:app/core/config/app_config_module.dart' as _i1021;
import 'package:app/data/repository/cart_repo_implm.dart' as _i317;
import 'package:app/data/sources/cart_data_source.dart' as _i373;
import 'package:app/data/sources/local/local_cart_data_source.dart' as _i364;
import 'package:app/domain/repository/cart_repo.dart' as _i563;
import 'package:app/domain/usecases/add_to_cart_usecase.dart' as _i144;
import 'package:app/domain/usecases/delete_from_cart_usecase.dart' as _i712;
import 'package:app/domain/usecases/get_cart_usecase.dart' as _i56;
import 'package:app/presentation/controller/cart_controller.dart' as _i942;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i373.CartDataSource>(
      () => _i364.LocalCartDataSource(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i563.CartRepository>(
      () => _i317.CartRepositoryImplementation(gh<_i373.CartDataSource>()),
    );
    gh.lazySingleton<_i144.AddToCartUseCase>(
      () => _i144.AddToCartUseCase(repository: gh<_i563.CartRepository>()),
    );
    gh.lazySingleton<_i712.DeleteFromCartUseCase>(
      () => _i712.DeleteFromCartUseCase(repository: gh<_i563.CartRepository>()),
    );
    gh.lazySingleton<_i56.GetCartUseCase>(
      () => _i56.GetCartUseCase(repository: gh<_i563.CartRepository>()),
    );
    gh.lazySingleton<_i942.CartController>(
      () => _i942.CartController(
        getCartUseCase: gh<_i56.GetCartUseCase>(),
        deleteFromCartUseCase: gh<_i712.DeleteFromCartUseCase>(),
        addToCartUseCase: gh<_i144.AddToCartUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i1021.RegisterModule {}
