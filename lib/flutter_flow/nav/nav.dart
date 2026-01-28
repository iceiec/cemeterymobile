import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';

import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? NewdashboardWidget() : EmeWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? NewdashboardWidget() : EmeWidget(),
        ),
        FFRoute(
          name: EmeWidget.routeName,
          path: EmeWidget.routePath,
          builder: (context, params) => EmeWidget(),
        ),
        FFRoute(
          name: LoginSignupPageWidget.routeName,
          path: LoginSignupPageWidget.routePath,
          builder: (context, params) => LoginSignupPageWidget(),
        ),
        FFRoute(
          name: SignupWidget.routeName,
          path: SignupWidget.routePath,
          builder: (context, params) => SignupWidget(),
        ),
        FFRoute(
          name: HomePageWidget.routeName,
          path: HomePageWidget.routePath,
          builder: (context, params) => HomePageWidget(),
        ),
        FFRoute(
          name: RecentTransactionWidget.routeName,
          path: RecentTransactionWidget.routePath,
          builder: (context, params) => RecentTransactionWidget(),
        ),
        FFRoute(
          name: ViewAllContractsWidget.routeName,
          path: ViewAllContractsWidget.routePath,
          builder: (context, params) => ViewAllContractsWidget(),
        ),
        FFRoute(
          name: EditProfileWidget.routeName,
          path: EditProfileWidget.routePath,
          asyncParams: {
            'users': getDoc(['users'], UsersRecord.fromSnapshot),
          },
          builder: (context, params) => EditProfileWidget(
            users: params.getParam(
              'users',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: PageTransactionWidget.routeName,
          path: PageTransactionWidget.routePath,
          asyncParams: {
            'get': getDoc(['contract'], ContractRecord.fromSnapshot),
            'transac':
                getDoc(['transactions'], TransactionsRecord.fromSnapshot),
          },
          builder: (context, params) => PageTransactionWidget(
            get: params.getParam(
              'get',
              ParamType.Document,
            ),
            transac: params.getParam(
              'transac',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: PaymentWidget.routeName,
          path: PaymentWidget.routePath,
          asyncParams: {
            'info': getDoc(['transactions'], TransactionsRecord.fromSnapshot),
            'get': getDoc(['contract'], ContractRecord.fromSnapshot),
          },
          builder: (context, params) => PaymentWidget(
            info: params.getParam(
              'info',
              ParamType.Document,
            ),
            get: params.getParam(
              'get',
              ParamType.Document,
            ),
            amount: params.getParam(
              'amount',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: TransactioNNWidget.routeName,
          path: TransactioNNWidget.routePath,
          asyncParams: {
            'transac':
                getDoc(['transactions'], TransactionsRecord.fromSnapshot),
            'get': getDoc(['contract'], ContractRecord.fromSnapshot),
          },
          builder: (context, params) => TransactioNNWidget(
            transac: params.getParam(
              'transac',
              ParamType.Document,
            ),
            get: params.getParam(
              'get',
              ParamType.Document,
            ),
            amount: params.getParam(
              'amount',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: ReceiptWidget.routeName,
          path: ReceiptWidget.routePath,
          builder: (context, params) => ReceiptWidget(),
        ),
        FFRoute(
          name: RenewalPageWidget.routeName,
          path: RenewalPageWidget.routePath,
          asyncParams: {
            'get': getDoc(['contract'], ContractRecord.fromSnapshot),
            'transac':
                getDoc(['transactions'], TransactionsRecord.fromSnapshot),
          },
          builder: (context, params) => RenewalPageWidget(
            get: params.getParam(
              'get',
              ParamType.Document,
            ),
            transac: params.getParam(
              'transac',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: PreviewRenewWidget.routeName,
          path: PreviewRenewWidget.routePath,
          asyncParams: {
            'get': getDoc(['contract'], ContractRecord.fromSnapshot),
            'transac':
                getDoc(['transactions'], TransactionsRecord.fromSnapshot),
          },
          builder: (context, params) => PreviewRenewWidget(
            get: params.getParam(
              'get',
              ParamType.Document,
            ),
            transac: params.getParam(
              'transac',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: RenewReceiptWidget.routeName,
          path: RenewReceiptWidget.routePath,
          asyncParams: {
            'contract': getDoc(['contract'], ContractRecord.fromSnapshot),
            'trans': getDoc(['transactions'], TransactionsRecord.fromSnapshot),
          },
          builder: (context, params) => RenewReceiptWidget(
            contract: params.getParam(
              'contract',
              ParamType.Document,
            ),
            trans: params.getParam(
              'trans',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: TransacRenewWidget.routeName,
          path: TransacRenewWidget.routePath,
          asyncParams: {
            'transac':
                getDoc(['transactions'], TransactionsRecord.fromSnapshot),
            'get': getDoc(['contract'], ContractRecord.fromSnapshot),
          },
          builder: (context, params) => TransacRenewWidget(
            transac: params.getParam(
              'transac',
              ParamType.Document,
            ),
            get: params.getParam(
              'get',
              ParamType.Document,
            ),
            amount: params.getParam(
              'amount',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: PaymongoWidget.routeName,
          path: PaymongoWidget.routePath,
          builder: (context, params) => PaymongoWidget(
            url: params.getParam(
              'url',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: DashboardWidget.routeName,
          path: DashboardWidget.routePath,
          builder: (context, params) => DashboardWidget(),
        ),
        FFRoute(
          name: ProfileWidget.routeName,
          path: ProfileWidget.routePath,
          builder: (context, params) => ProfileWidget(),
        ),
        FFRoute(
          name: PaylocationOptionWidget.routeName,
          path: PaylocationOptionWidget.routePath,
          builder: (context, params) => PaylocationOptionWidget(),
        ),
        FFRoute(
          name: RenewlocationOptionWidget.routeName,
          path: RenewlocationOptionWidget.routePath,
          builder: (context, params) => RenewlocationOptionWidget(),
        ),
        FFRoute(
          name: RenewDetailsWidget.routeName,
          path: RenewDetailsWidget.routePath,
          asyncParams: {
            'get': getDoc(['contract'], ContractRecord.fromSnapshot),
            'trans': getDoc(['transactions'], TransactionsRecord.fromSnapshot),
          },
          builder: (context, params) => RenewDetailsWidget(
            get: params.getParam(
              'get',
              ParamType.Document,
            ),
            trans: params.getParam(
              'trans',
              ParamType.Document,
            ),
            amount: params.getParam(
              'amount',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: RenewallpaymentdetailsWidget.routeName,
          path: RenewallpaymentdetailsWidget.routePath,
          builder: (context, params) => RenewallpaymentdetailsWidget(
            contractID: params.getParam(
              'contractID',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: BalanceepaymentdetailsWidget.routeName,
          path: BalanceepaymentdetailsWidget.routePath,
          builder: (context, params) => BalanceepaymentdetailsWidget(
            contractID: params.getParam(
              'contractID',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: SearchTransactionWidget.routeName,
          path: SearchTransactionWidget.routePath,
          builder: (context, params) => SearchTransactionWidget(),
        ),
        FFRoute(
          name: ReceipttWidget.routeName,
          path: ReceipttWidget.routePath,
          builder: (context, params) => ReceipttWidget(
            amount: params.getParam(
              'amount',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ReceiptnewWidget.routeName,
          path: ReceiptnewWidget.routePath,
          builder: (context, params) => ReceiptnewWidget(),
        ),
        FFRoute(
          name: CancelWidget.routeName,
          path: CancelWidget.routePath,
          builder: (context, params) => CancelWidget(),
        ),
        FFRoute(
          name: VerificationResponseWidget.routeName,
          path: VerificationResponseWidget.routePath,
          builder: (context, params) => VerificationResponseWidget(),
        ),
        FFRoute(
          name: NewsigninWidget.routeName,
          path: NewsigninWidget.routePath,
          builder: (context, params) => NewsigninWidget(),
        ),
        FFRoute(
          name: SignWidget.routeName,
          path: SignWidget.routePath,
          builder: (context, params) => SignWidget(),
        ),
        FFRoute(
          name: NewdashboardWidget.routeName,
          path: NewdashboardWidget.routePath,
          builder: (context, params) => NewdashboardWidget(),
        ),
        FFRoute(
          name: NotificationsWidget.routeName,
          path: NotificationsWidget.routePath,
          builder: (context, params) => NotificationsWidget(),
        ),
        FFRoute(
          name: FormnavigationWidget.routeName,
          path: FormnavigationWidget.routePath,
          builder: (context, params) => FormnavigationWidget(),
        ),
        FFRoute(
          name: ComprehensiveNavigationHub.routeName,
          path: ComprehensiveNavigationHub.routePath,
          builder: (context, params) => ComprehensiveNavigationHub(),
        ),
        FFRoute(
          name: Modern360Navigation.routeName,
          path: Modern360Navigation.routePath,
          builder: (context, params) => Modern360Navigation(),
        ),
        FFRoute(
          name: CemeteryKioskNavigation.routeName,
          path: CemeteryKioskNavigation.routePath,
          builder: (context, params) => CemeteryKioskNavigation(),
        ),
        FFRoute(
          name: RightStreetStartWidget.routeName,
          path: RightStreetStartWidget.routePath,
          builder: (context, params) => RightStreetStartWidget(),
        ),
        FFRoute(
          name: LeftStreetStartWidget.routeName,
          path: LeftStreetStartWidget.routePath,
          builder: (context, params) => LeftStreetStartWidget(),
        ),
        FFRoute(
          name: TopStreetStartWidget.routeName,
          path: TopStreetStartWidget.routePath,
          builder: (context, params) => TopStreetStartWidget(),
        ),
        FFRoute(
          name: MainGateStartWidget.routeName,
          path: MainGateStartWidget.routePath,
          builder: (context, params) => MainGateStartWidget(),
        ),
        FFRoute(
          name: NewprofileWidget.routeName,
          path: NewprofileWidget.routePath,
          builder: (context, params) => NewprofileWidget(
            idDecesaed: params.getParam(
              'idDecesaed',
              ParamType.int,
            ),
            registeredName: params.getParam(
              'registeredName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: EditprofileformWidget.routeName,
          path: EditprofileformWidget.routePath,
          builder: (context, params) => EditprofileformWidget(),
        ),
        FFRoute(
          name: ForgotpasswordWidget.routeName,
          path: ForgotpasswordWidget.routePath,
          builder: (context, params) => ForgotpasswordWidget(),
        ),
        FFRoute(
          name: RedirectionPageWidget.routeName,
          path: RedirectionPageWidget.routePath,
          builder: (context, params) => RedirectionPageWidget(),
        ),
        FFRoute(
          name: FormnavigationSignINWidget.routeName,
          path: FormnavigationSignINWidget.routePath,
          builder: (context, params) => FormnavigationSignINWidget(),
        ),
        FFRoute(
          name: TransactionnewWidget.routeName,
          path: TransactionnewWidget.routePath,
          asyncParams: {
            'contract': getDoc(['contract'], ContractRecord.fromSnapshot),
          },
          builder: (context, params) => TransactionnewWidget(
            amount: params.getParam(
              'amount',
              ParamType.int,
            ),
            contractid: params.getParam(
              'contractid',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['contract'],
            ),
            years: params.getParam(
              'years',
              ParamType.int,
            ),
            contract: params.getParam(
              'contract',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: ViewinfoWidget.routeName,
          path: ViewinfoWidget.routePath,
          builder: (context, params) => ViewinfoWidget(
            name: params.getParam(
              'name',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: NewsearchpayWidget.routeName,
          path: NewsearchpayWidget.routePath,
          builder: (context, params) => NewsearchpayWidget(),
        ),
        FFRoute(
          name: PayDeceaseWidget.routeName,
          path: PayDeceaseWidget.routePath,
          builder: (context, params) => PayDeceaseWidget(),
        ),
        FFRoute(
          name: TransactiondetailsbalanceWidget.routeName,
          path: TransactiondetailsbalanceWidget.routePath,
          builder: (context, params) {
            print('DEBUG ROUTE PARAMETERS:');
            print('deceasedName param: ${params.getParam('deceasedName', ParamType.String)}');
            print('amount param: ${params.getParam('amount', ParamType.int)}');
            print('contractid param: ${params.getParam('contractid', ParamType.int)}');
            
            return TransactiondetailsbalanceWidget(
              amount: params.getParam(
                'amount',
                ParamType.int,
              ),
              contractid: params.getParam(
                'contractid',
                ParamType.int,
              ),
              years: params.getParam(
                'years',
                ParamType.int,
              ),
              type: params.getParam(
                'type',
                ParamType.String,
              ),
              locationtype: params.getParam(
                'locationtype',
                ParamType.String,
              ),
              deceasedName: params.getParam(
                'deceasedName',
                ParamType.String,
              ),
            );
          },
        ),
        FFRoute(
          name: CreateAccount2Widget.routeName,
          path: CreateAccount2Widget.routePath,
          builder: (context, params) => CreateAccount2Widget(),
        ),
        FFRoute(
          name: TransactiondetailsrenewWidget.routeName,
          path: TransactiondetailsrenewWidget.routePath,
          builder: (context, params) => TransactiondetailsrenewWidget(
            amount: params.getParam(
              'amount',
              ParamType.int,
            ),
            contractid: params.getParam(
              'contractid',
              ParamType.int,
            ),
            years: params.getParam(
              'years',
              ParamType.int,
            ),
            type: params.getParam(
              'type',
              ParamType.String,
            ),
            newExpirationDate: params.getParam(
              'newExpirationDate',
              ParamType.DateTime,
            ),
            balance: params.getParam(
              'balance',
              ParamType.int,
            ),
            typelocation: params.getParam(
              'typelocation',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ReceiptnewwWidget.routeName,
          path: ReceiptnewwWidget.routePath,
          builder: (context, params) => ReceiptnewwWidget(
            amount: params.getParam(
              'amount',
              ParamType.int,
            ),
            bankname: params.getParam(
              'bankname',
              ParamType.String,
            ),
            banknumber: params.getParam(
              'banknumber',
              ParamType.String,
            ),
            transactionid: params.getParam(
              'transactionid',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: NaviWidget.routeName,
          path: NaviWidget.routePath,
          builder: (context, params) => NaviWidget(),
        ),
        FFRoute(
          name: Navi1Widget.routeName,
          path: Navi1Widget.routePath,
          builder: (context, params) => Navi1Widget(),
        ),
        FFRoute(
          name: Nav2Widget.routeName,
          path: Nav2Widget.routePath,
          builder: (context, params) => Nav2Widget(),
        ),
        FFRoute(
          name: Nav3Widget.routeName,
          path: Nav3Widget.routePath,
          builder: (context, params) => Nav3Widget(),
        ),
        FFRoute(
          name: Nav4Widget.routeName,
          path: Nav4Widget.routePath,
          builder: (context, params) => Nav4Widget(),
        ),
        FFRoute(
          name: Nav5Widget.routeName,
          path: Nav5Widget.routePath,
          builder: (context, params) => Nav5Widget(),
        ),
        FFRoute(
          name: Nav6Widget.routeName,
          path: Nav6Widget.routePath,
          builder: (context, params) => Nav6Widget(),
        ),
        FFRoute(
          name: Nav7Widget.routeName,
          path: Nav7Widget.routePath,
          builder: (context, params) => Nav7Widget(),
        ),
        FFRoute(
          name: Nav8Widget.routeName,
          path: Nav8Widget.routePath,
          builder: (context, params) => Nav8Widget(),
        ),
        FFRoute(
          name: Nav9Widget.routeName,
          path: Nav9Widget.routePath,
          builder: (context, params) => Nav9Widget(),
        ),
        FFRoute(
          name: Nav10Widget.routeName,
          path: Nav10Widget.routePath,
          builder: (context, params) => Nav10Widget(),
        ),
        FFRoute(
          name: Nav11Widget.routeName,
          path: Nav11Widget.routePath,
          builder: (context, params) => Nav11Widget(),
        ),
        FFRoute(
          name: Nav12Widget.routeName,
          path: Nav12Widget.routePath,
          builder: (context, params) => Nav12Widget(),
        ),
        FFRoute(
          name: Nav13Widget.routeName,
          path: Nav13Widget.routePath,
          builder: (context, params) => Nav13Widget(),
        ),
        FFRoute(
          name: Nav14Widget.routeName,
          path: Nav14Widget.routePath,
          builder: (context, params) => Nav14Widget(),
        ),
        FFRoute(
          name: Nav15Widget.routeName,
          path: Nav15Widget.routePath,
          builder: (context, params) => Nav15Widget(),
        ),
        FFRoute(
          name: Nav16Widget.routeName,
          path: Nav16Widget.routePath,
          builder: (context, params) => Nav16Widget(),
        ),
        FFRoute(
          name: Nav17Widget.routeName,
          path: Nav17Widget.routePath,
          builder: (context, params) => Nav17Widget(),
        ),
        FFRoute(
          name: Nav18Widget.routeName,
          path: Nav18Widget.routePath,
          builder: (context, params) => Nav18Widget(),
        ),
        FFRoute(
          name: Nav19Widget.routeName,
          path: Nav19Widget.routePath,
          builder: (context, params) => Nav19Widget(),
        ),
        FFRoute(
          name: Nav20Widget.routeName,
          path: Nav20Widget.routePath,
          builder: (context, params) => Nav20Widget(),
        ),
        FFRoute(
          name: Nav21Widget.routeName,
          path: Nav21Widget.routePath,
          builder: (context, params) => Nav21Widget(),
        ),
        FFRoute(
          name: Nav22Widget.routeName,
          path: Nav22Widget.routePath,
          builder: (context, params) => Nav22Widget(),
        ),
        FFRoute(
          name: Nav23Widget.routeName,
          path: Nav23Widget.routePath,
          builder: (context, params) => Nav23Widget(),
        ),
        FFRoute(
          name: Nav24Widget.routeName,
          path: Nav24Widget.routePath,
          builder: (context, params) => Nav24Widget(),
        ),
        FFRoute(
          name: Nav25Widget.routeName,
          path: Nav25Widget.routePath,
          builder: (context, params) => Nav25Widget(),
        ),
        FFRoute(
          name: Nav26Widget.routeName,
          path: Nav26Widget.routePath,
          builder: (context, params) => Nav26Widget(),
        ),
        FFRoute(
          name: Nav27Widget.routeName,
          path: Nav27Widget.routePath,
          builder: (context, params) => Nav27Widget(),
        ),
        FFRoute(
          name: Nav28Widget.routeName,
          path: Nav28Widget.routePath,
          builder: (context, params) => Nav28Widget(),
        ),
        FFRoute(
          name: Nav29Widget.routeName,
          path: Nav29Widget.routePath,
          builder: (context, params) => Nav29Widget(),
        ),
        FFRoute(
          name: Nav30Widget.routeName,
          path: Nav30Widget.routePath,
          builder: (context, params) => Nav30Widget(),
        ),
        FFRoute(
          name: Nav31Widget.routeName,
          path: Nav31Widget.routePath,
          builder: (context, params) => Nav31Widget(),
        ),
        FFRoute(
          name: Nav32Widget.routeName,
          path: Nav32Widget.routePath,
          builder: (context, params) => Nav32Widget(),
        ),
        FFRoute(
          name: Nav33Widget.routeName,
          path: Nav33Widget.routePath,
          builder: (context, params) => Nav33Widget(),
        ),
        FFRoute(
          name: Nav34Widget.routeName,
          path: Nav34Widget.routePath,
          builder: (context, params) => Nav34Widget(),
        ),
        FFRoute(
          name: Nav35Widget.routeName,
          path: Nav35Widget.routePath,
          builder: (context, params) => Nav35Widget(),
        ),
        FFRoute(
          name: Nav36Widget.routeName,
          path: Nav36Widget.routePath,
          builder: (context, params) => Nav36Widget(),
        ),
        FFRoute(
          name: RegisterDeceasedWidget.routeName,
          path: RegisterDeceasedWidget.routePath,
          builder: (context, params) => RegisterDeceasedWidget(),
        ),
        FFRoute(
          name: RegisterBeneficiaryWidget.routeName,
          path: RegisterBeneficiaryWidget.routePath,
          builder: (context, params) => RegisterBeneficiaryWidget(
            contractID: params.getParam(
              'contractID',
              ParamType.int,
            ),
            ref: params.getParam(
              'ref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['registeredDeceasedUser'],
            ),
          ),
        ),
        FFRoute(
          name: CheckWidget.routeName,
          path: CheckWidget.routePath,
          builder: (context, params) => CheckWidget(
            contractID: params.getParam(
              'contractID',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: AiChatWidget.routeName,
          path: AiChatWidget.routePath,
          builder: (context, params) => AiChatWidget(),
        ),
        FFRoute(
          name: AiChatPage.routeName,
          path: AiChatPage.routePath,
          builder: (context, params) => AiChatPage(),
        ),
        FFRoute(
          name: ScanVisitorQrWidget.routeName,
          path: ScanVisitorQrWidget.routePath,
          builder: (context, params) => ScanVisitorQrWidget(),
        ),
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/eme';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
