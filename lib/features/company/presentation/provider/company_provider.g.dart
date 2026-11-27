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
          CompanyRepository<Company>,
          CompanyRepository<Company>,
          CompanyRepository<Company>
        >
    with $Provider<CompanyRepository<Company>> {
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
  $ProviderElement<CompanyRepository<Company>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CompanyRepository<Company> create(Ref ref) {
    return company(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CompanyRepository<Company> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CompanyRepository<Company>>(value),
    );
  }
}

String _$companyHash() => r'a402cb33fc7ea4277c5c0070df42824b12bf6a87';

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
          AsyncValue<List<Company>>,
          List<Company>,
          Stream<List<Company>>
        >
    with $FutureModifier<List<Company>>, $StreamProvider<List<Company>> {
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
  $StreamProviderElement<List<Company>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Company>> create(Ref ref) {
    return companiesGetAll(ref);
  }
}

String _$companiesGetAllHash() => r'492ed570be5bf31756e7e5a886eec3582b3b1f1d';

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

String _$companyNotifierHash() => r'7184a289009eca616e441b6d70f7022a52295d8c';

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
