// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'company_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(company)
final companyProvider = CompanyProvider._();

final class CompanyProvider
    extends
        $FunctionalProvider<
          CompanyRepository,
          CompanyRepository,
          CompanyRepository
        >
    with $Provider<CompanyRepository> {
  CompanyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'companyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$companyHash();

  @$internal
  @override
  $ProviderElement<CompanyRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CompanyRepository create(Ref ref) {
    return company(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CompanyRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CompanyRepository>(value),
    );
  }
}

String _$companyHash() => r'd0cbad040e3da644a7f1ac7135146e60fd850db0';

@ProviderFor(saveCompanyUseCase)
final saveCompanyUseCaseProvider = SaveCompanyUseCaseProvider._();

final class SaveCompanyUseCaseProvider
    extends
        $FunctionalProvider<
          SaveCompanyUseCase,
          SaveCompanyUseCase,
          SaveCompanyUseCase
        >
    with $Provider<SaveCompanyUseCase> {
  SaveCompanyUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveCompanyUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveCompanyUseCaseHash();

  @$internal
  @override
  $ProviderElement<SaveCompanyUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SaveCompanyUseCase create(Ref ref) {
    return saveCompanyUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveCompanyUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveCompanyUseCase>(value),
    );
  }
}

String _$saveCompanyUseCaseHash() =>
    r'b620ad1d4449153d5bcf44511ecfde6b9fae49bf';

@ProviderFor(deleteCompanyUseCase)
final deleteCompanyUseCaseProvider = DeleteCompanyUseCaseProvider._();

final class DeleteCompanyUseCaseProvider
    extends
        $FunctionalProvider<
          DeleteCompanyUseCase,
          DeleteCompanyUseCase,
          DeleteCompanyUseCase
        >
    with $Provider<DeleteCompanyUseCase> {
  DeleteCompanyUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteCompanyUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteCompanyUseCaseHash();

  @$internal
  @override
  $ProviderElement<DeleteCompanyUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeleteCompanyUseCase create(Ref ref) {
    return deleteCompanyUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteCompanyUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteCompanyUseCase>(value),
    );
  }
}

String _$deleteCompanyUseCaseHash() =>
    r'fd8c2a1c0611ffd2ca3b4789b2f1a7c884f13b8b';

@ProviderFor(getCompaniesUseCase)
final getCompaniesUseCaseProvider = GetCompaniesUseCaseProvider._();

final class GetCompaniesUseCaseProvider
    extends
        $FunctionalProvider<
          GetCompaniesUseCase,
          GetCompaniesUseCase,
          GetCompaniesUseCase
        >
    with $Provider<GetCompaniesUseCase> {
  GetCompaniesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getCompaniesUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getCompaniesUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetCompaniesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetCompaniesUseCase create(Ref ref) {
    return getCompaniesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetCompaniesUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetCompaniesUseCase>(value),
    );
  }
}

String _$getCompaniesUseCaseHash() =>
    r'2e69f80cb9435d3e2e7da0198392ca635eb1ef30';

@ProviderFor(companiesGetAll)
final companiesGetAllProvider = CompaniesGetAllProvider._();

final class CompaniesGetAllProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CompanyEntity>>,
          List<CompanyEntity>,
          Stream<List<CompanyEntity>>
        >
    with
        $FutureModifier<List<CompanyEntity>>,
        $StreamProvider<List<CompanyEntity>> {
  CompaniesGetAllProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'companiesGetAllProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$companiesGetAllHash();

  @$internal
  @override
  $StreamProviderElement<List<CompanyEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<CompanyEntity>> create(Ref ref) {
    return companiesGetAll(ref);
  }
}

String _$companiesGetAllHash() => r'f93368cfa8ee51f89ca2960d7754352820493e2e';

@ProviderFor(CompanyNotifier)
final companyNotifierProvider = CompanyNotifierProvider._();

final class CompanyNotifierProvider
    extends $AsyncNotifierProvider<CompanyNotifier, void> {
  CompanyNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'companyNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$companyNotifierHash();

  @$internal
  @override
  CompanyNotifier create() => CompanyNotifier();
}

String _$companyNotifierHash() => r'3788498ecad392e80e67ad26b908d1d9e26d7ab1';

abstract class _$CompanyNotifier extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
