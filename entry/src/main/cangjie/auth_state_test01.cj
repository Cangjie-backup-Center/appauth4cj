/**
 * Created on 2025/9/28
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog
import appauth.AuthState
import appauth.AuthorizationException
import appauth.AuthorizationResponse
import appauth.AuthorizationRequest
import appauth.TokenResponse
import appauth.RegistrationResponse
import appauth.AuthorizationRequest_Scope
import appauth.AuthorizationResponse_Builder
import appauth.GrantTypeValues
import appauth.NoClientAuthentication
import appauth.ClientSecretBasic
import appauth.ClientSecretPost
import appauth.AuthorizationService
import appauth.AuthStateAction
import appauth.ClientAuthentication

@Entry
@Component
public class AuthStateTest01 {

    private let ONE_SECOND: Int64 = 1000
    private let TWO_MINUTES: Int64 = 120000

    @State @Watch[messageLog] // 结果显示，true为正确-符合预期，false为错误-不符合预期
    var resultMessage: String = ""

    func messageLog(): Unit {
    	Hilog.error(222, "AuthStateTest01", resultMessage)
    }

    func build() {
        Column {
            Scroll() {
                Row(2) {
                    Column() {

                        Button("testInitialServiceConfig")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testInitialServiceConfig")
                            .onClick {
                                =>
                                    var state = AuthState(TestValues.getTestServiceConfig())
                                    if (state.getLastAuthorizationResponse().isNone() &&
                                        state.getLastTokenResponse().isNone() &&
                                        state.getLastRegistrationResponse().isNone()
                                    ) {
                                        resultMessage = "方法:testInitialServiceConfig =====> true"
                                    } else {
                                        resultMessage = "方法:testInitialServiceConfig =====> false"
                                    }
                            }

                        Button("testInitialState")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testInitialState")
                            .onClick {
                                =>
                                    var state = AuthState()
                                    if (state.getAccessToken().isEmpty() &&
                                        state.getAccessTokenExpirationTime() == -1 &&
                                        state.getIdToken().isEmpty() &&
                                        state.getRefreshToken().isEmpty() &&
                                        state.getLastAuthorizationResponse().isNone() &&
                                        state.getLastTokenResponse().isNone() &&
                                        state.getLastRegistrationResponse().isNone() &&
                                        state.getScope().isEmpty() &&
                                        state.getScopeSet().isEmpty()
                                    ) {
                                        resultMessage = "方法:testInitialState =====> true"
                                    } else {
                                        resultMessage = "方法:testInitialState =====> false"
                                    }
                            }

                        Button("testInitialState_fromAuthorizationResponse")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testInitialState_fromAuthorizationResponse")
                            .onClick {
                                =>
                                    var authCodeRequest: AuthorizationRequest = TestValues.getTestAuthRequest()
                                    var resp: AuthorizationResponse = TestValues.getTestAuthResponse()
                                    var state = AuthState(resp, Option<AuthorizationException>.None)
                                    if (state.isAuthorized() == false &&
                                        state.getAccessToken().isEmpty() &&
                                        state.getAccessTokenExpirationTime() == -1 &&
                                        state.getIdToken().isEmpty() &&
                                        state.getRefreshToken().isEmpty() &&

                                        state.getAuthorizationException().isNone() &&
                                        state.getLastAuthorizationResponse().isNone() &&
                                        state.getLastTokenResponse().isNone() &&

                                        state.getScope().isEmpty() &&
                                        state.getScopeSet().isEmpty()
                                    ) {
                                        resultMessage = "方法:testInitialState_fromAuthorizationResponse =====> true"
                                    } else {
                                        resultMessage = "方法:testInitialState_fromAuthorizationResponse =====> false"
                                    }
                            }

                        Button("testInitialState_fromAuthorizationException")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testInitialState_fromAuthorizationException")
                            .onClick {
                                =>
                                    var state = AuthState(Option<AuthorizationResponse>.None, AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED)
                                    var ex = state.getAuthorizationException().getOrThrow()
                                    if (state.isAuthorized() == false &&
                                        state.getAccessToken().isEmpty() &&
                                        state.getAccessTokenExpirationTime() == -1 &&
                                        state.getIdToken().isEmpty() &&
                                        state.getRefreshToken().isEmpty() &&

                                        ex.equals(AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED) &&
                                        state.getLastAuthorizationResponse().isNone() &&
                                        state.getLastTokenResponse().isNone() &&

                                        state.getScope().isEmpty() &&
                                        state.getScopeSet().isEmpty()
                                    ) {
                                        resultMessage = "方法:testInitialState_fromAuthorizationException =====> true"
                                    } else {
                                        resultMessage = "方法:testInitialState_fromAuthorizationException =====> false"
                                    }
                            }

                        Button("testInitialState_fromAuthorizationResponse_withModifiedScope")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testInitialState_fromAuthorizationResponse_withModifiedScope")
                            .onClick {
                                =>
                                    var resp: AuthorizationResponse = TestValues.getTestAuthResponse()
                                    var state = AuthState(resp, Option<AuthorizationException>.None)
                                    if (state.getScope() == resp.scope  &&
                                        state.getScopeSet().contains(all: resp.getScopeSet())
                                    ) {
                                        resultMessage = "方法:testInitialState_fromAuthorizationResponse_withModifiedScope =====> true"
                                    } else {
                                        resultMessage = "方法:testInitialState_fromAuthorizationResponse_withModifiedScope =====> false"
                                    }
                            }

                        Button("testInitialState_fromAuthorizationResponseAndTokenResponse")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testInitialState_fromAuthorizationResponseAndTokenResponse")
                            .onClick {
                                =>
                                    var authResp: AuthorizationResponse = TestValues.getTestAuthResponse()
                                    var tokenResp: TokenResponse = TestValues.getTestAuthCodeExchangeResponse()
                                    var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)
                                    if (state.getAccessToken().isEmpty() &&
                                        state.getAccessTokenExpirationTime() == -1 &&
                                        state.getIdToken().isEmpty() &&
                                        state.getRefreshToken() == TestValues.TEST_REFRESH_TOKEN &&
                                        state.getLastAuthorizationResponse() is AuthorizationResponse &&
                                        state.getLastTokenResponse() is TokenResponse &&
                                        state.getLastRegistrationResponse().isNone() &&
                                        state.getScope() == authResp.request.scope &&
                                        state.getScopeSet().contains(all: authResp.request.getScopeSet())
                                    ) {
                                        resultMessage = "方法:testInitialState_fromAuthorizationResponseAndTokenResponse =====> true"
                                    } else {
                                        resultMessage = "方法:testInitialState_fromAuthorizationResponseAndTokenResponse =====> false"
                                    }
                            }

                        Button("testInitialState_fromRegistrationResponse")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testInitialState_fromRegistrationResponse")
                            .onClick {
                                =>
                                    var regResp: RegistrationResponse = TestValues.getTestRegistrationResponse()
                                    var state = AuthState(regResp)
                                    if (state.isAuthorized() == false &&
                                        state.getAccessToken().isEmpty() &&
                                        state.getAccessTokenExpirationTime() == -1 &&
                                        state.getIdToken().isEmpty() &&
                                        state.getRefreshToken().isEmpty() &&

                                        state.getAuthorizationException().isNone() &&
                                        state.getLastAuthorizationResponse().isNone() &&
                                        state.getLastTokenResponse().isNone() &&
                                        state.getLastRegistrationResponse() is RegistrationResponse &&

                                        state.getScope().isEmpty() &&
                                        state.getScopeSet().isEmpty()
                                    ) {
                                        resultMessage = "方法:testInitialState_fromRegistrationResponse =====> true"
                                    } else {
                                        resultMessage = "方法:testInitialState_fromRegistrationResponse =====> false"
                                    }
                            }

                        Button("testConstructor_withAuthResponseAndException")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testConstructor_withAuthResponseAndException")
                            .onClick {
                                =>
                                    try {
                                        var state = AuthState(TestValues.getTestAuthResponse(), AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED)
                                        resultMessage = "方法:testConstructor_withAuthResponseAndException =====> false"
                                    } catch (e: IllegalArgumentException) {
                                        resultMessage = "方法:testConstructor_withAuthResponseAndException =====> true"
                                    }

                            }

                        Button("testUpdate_authResponseWithException_authErrorType")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testUpdate_authResponseWithException_authErrorType")
                            .onClick {
                                => //var state = AuthState(Option<AuthorizationResponse>.None, AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED)
                                    var state = AuthState()
                                    state.update(Option<AuthorizationResponse>.None, AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED)
                                    if (state.getAuthorizationException().getOrThrow().equals(AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED)) {
                                        resultMessage = "方法:testUpdate_authResponseWithException_authErrorType =====> true"
                                    } else {
                                        resultMessage = "方法:testUpdate_authResponseWithException_authErrorType =====> false"
                                    }

                            }

                        Button("testUpdate_authResponseWithException_ignoredErrorType")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testUpdate_authResponseWithException_ignoredErrorType")
                            .onClick {
                                =>
                                    var state = AuthState()
                                    state.update(Option<AuthorizationResponse>.None, AuthorizationException.GENERAL_ERRORS_USER_CANCELED_AUTH_FLOW)
    //                                if (state.getAuthorizationException().getOrThrow().equals(AuthorizationException.GENERAL_ERRORS_USER_CANCELED_AUTH_FLOW)) {
    //                                	resultMessage = "方法:testUpdate_authResponseWithException_ignoredErrorType =====> true"
    //                                } else {
    //                                	resultMessage = "方法:testUpdate_authResponseWithException_ignoredErrorType =====> false"
    //                                }
                            }

                        Button("testUpdate_tokenResponseWithException_tokenErrorType")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testUpdate_tokenResponseWithException_tokenErrorType")
                            .onClick {
                                =>
                                    var state = AuthState()
                                    state.update(Option<TokenResponse>.None, AuthorizationException.TOKEN_REQUEST_ERRORS_UNAUTHORIZED_CLIENT)
    //                                if (state.getAuthorizationException().getOrThrow().equals(AuthorizationException.TOKEN_REQUEST_ERRORS_UNAUTHORIZED_CLIENT)) {
    //                                	resultMessage = "方法:testUpdate_tokenResponseWithException_tokenErrorType =====> true"
    //                                } else {
    //                                	resultMessage = "方法:testUpdate_tokenResponseWithException_tokenErrorType =====> false"
    //                                }
                            }

                        Button("testUpdate_tokenResponseWithException_ignoredErrorType")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testUpdate_tokenResponseWithException_ignoredErrorType")
                            .onClick {
                                =>
                                    var state = AuthState()
                                    state.update(Option<TokenResponse>.None, AuthorizationException.GENERAL_ERRORS_NETWORK_ERROR)
    //                                if (state.getAuthorizationException().getOrThrow().equals(AuthorizationException.GENERAL_ERRORS_NETWORK_ERROR)) {
    //                                	resultMessage = "方法:testUpdate_tokenResponseWithException_ignoredErrorType =====> true"
    //                                } else {
    //                                	resultMessage = "方法:testUpdate_tokenResponseWithException_ignoredErrorType =====> false"
    //                                }
                            }

                        Button("testUpdate_withAuthResponseAndException")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testUpdate_withAuthResponseAndException")
                            .onClick {
                                =>
                                    var state = AuthState()
                                    try {
                                        state.update(TestValues.getTestAuthResponse(), AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED)
                                        resultMessage = "方法:testUpdate_withAuthResponseAndException =====> false"
                                    } catch (e: IllegalArgumentException) {
                                        resultMessage = "方法:testUpdate_withAuthResponseAndException =====> true"
                                    }
                            }

                        Button("testUpdate_withTokenResponseAndException")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testUpdate_withTokenResponseAndException")
                            .onClick {
                                =>
                                    try {
                                        var state = AuthState(TestValues.getTestAuthResponse(), Option<AuthorizationException>.None)
                                        state.update(TestValues.getTestAuthCodeExchangeResponse(), AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED)
                                        resultMessage = "方法:testUpdate_withTokenResponseAndException =====> false"
                                    } catch (e: IllegalArgumentException) {
                                        resultMessage = "方法:testUpdate_withTokenResponseAndException =====> true"
                                    }
                            }

                        Button("testGetAccessToken_fromAuthResponse")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testGetAccessToken_fromAuthResponse")
                            .onClick {
                                =>
                                    var authReq = TestValues.getMinimalAuthRequestBuilder("code token").setScope(AuthorizationRequest_Scope.EMAIL).build()
                                    var authResp = AuthorizationResponse_Builder(authReq)
                                                    .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                                                    .setAccessToken(TestValues.TEST_ACCESS_TOKEN)
                                                    .setState(authReq.state)
                                                    .build()
                                    var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
                                    var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)
                                    if (state.getAccessToken() == authResp.accessToken) {
                                        resultMessage = "方法:testGetAccessToken_fromAuthResponse =====> true"
                                    } else {
                                        resultMessage = "方法:testGetAccessToken_fromAuthResponse =====> false"
                                    }
                            }

                        Button("testGetAccessToken_fromTokenResponse")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testGetAccessToken_fromTokenResponse")
                            .onClick {
                                =>
                                    var authReq = TestValues.getMinimalAuthRequestBuilder("code token").setScope(AuthorizationRequest_Scope.EMAIL).build()
                                    var authResp = AuthorizationResponse_Builder(authReq)
                                                    .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                                                    .setAccessToken("older_token")
                                                    .setState(authReq.state)
                                                    .build()
                                    var tokenResp = TestValues.getTestAuthCodeExchangeResponseBuilder().setAccessToken("newer_token").build()
                                    var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)
                                    if (state.getAccessToken() == tokenResp.accessToken) {
                                        resultMessage = "方法:testGetAccessToken_fromTokenResponse =====> true"
                                    } else {
                                        resultMessage = "方法:testGetAccessToken_fromTokenResponse =====> false"
                                    }
                            }

                        Button("testGetIdToken_fromAuthResponse")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testGetIdToken_fromAuthResponse")
                            .onClick {
                                =>
                                    var authReq = TestValues.getMinimalAuthRequestBuilder("code id_token").setScope(AuthorizationRequest_Scope.EMAIL).build()
                                    var authResp = AuthorizationResponse_Builder(authReq)
                                                    .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                                                    .setIdToken(TestValues.TEST_ID_TOKEN)
                                                    .setState(authReq.state)
                                                    .build()
                                    var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
                                    var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)
                                    if (state.getIdToken() == tokenResp.idToken) {
                                        resultMessage = "方法:testGetIdToken_fromAuthResponse =====> true"
                                    } else {
                                        resultMessage = "方法:testGetIdToken_fromAuthResponse =====> false"
                                    }
                            }

                        Button("testGetIdToken_fromTokenResponse")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testGetIdToken_fromTokenResponse")
                            .onClick {
                                =>
                                    var authReq = TestValues.getMinimalAuthRequestBuilder("code id_token").setScope(AuthorizationRequest_Scope.EMAIL).build()
                                    var authResp = AuthorizationResponse_Builder(authReq)
                                                    .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                                                    .setIdToken("older.token.value")
                                                    .setState(authReq.state)
                                                    .build()
                                    var tokenResp = TestValues.getTestAuthCodeExchangeResponseBuilder().setIdToken("newer.token.value").build()
                                    var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)
                                    if (state.getIdToken() == tokenResp.idToken) {
                                        resultMessage = "方法:testGetIdToken_fromTokenResponse =====> true"
                                    } else {
                                        resultMessage = "方法:testGetIdToken_fromTokenResponse =====> false"
                                    }
                            }
                    }.width(50.percent).height(100.percent)

                    Column() {

                        Button("testCreateTokenRefreshRequest")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testCreateTokenRefreshRequest")
                            .onClick {
                                =>
                                    var authResp = TestValues.getTestAuthResponse()
                                    var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
                                    var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)
                                    var request = state.createTokenRefreshRequest()

                                    var uriString01 = request.configuration.tokenEndpoint
                                    var uriString02 = state.getAuthorizationServiceConfiguration().getOrThrow().tokenEndpoint

                                    if (uriString01.isNone() || uriString02.isNone()) {
                                        resultMessage = "方法:testCreateTokenRefreshRequest =====> false"
                                        return
                                    }

                                    if (uriString01.getOrThrow().toString() == uriString02.getOrThrow().toString()) {
                                        resultMessage = "方法:testCreateTokenRefreshRequest01 =====> true"
                                    } else {
                                        resultMessage = "方法:testCreateTokenRefreshRequest01 =====> false"
                                    }
                                    if (request.clientId == authResp.request.clientId) {
                                        resultMessage = "方法:testCreateTokenRefreshRequest02 =====> true"
                                    } else {
                                        resultMessage = "方法:testCreateTokenRefreshRequest02 =====> false"
                                    }
                                    if (request.grantType == GrantTypeValues.REFRESH_TOKEN) {
                                        resultMessage = "方法:testCreateTokenRefreshRequest03 =====> true"
                                    } else {
                                        resultMessage = "方法:testCreateTokenRefreshRequest03 =====> false"
                                    }
                                    if (request.refreshToken == state.getRefreshToken()) {
                                        resultMessage = "方法:testCreateTokenRefreshRequest04 =====> true"
                                    } else {
                                        resultMessage = "方法:testCreateTokenRefreshRequest04 =====> false"
                                    }
                            }

                        Button("testGetNeedsTokenRefresh")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testGetNeedsTokenRefresh")
                            .onClick {
                                =>
                                    var authReq = TestValues.getMinimalAuthRequestBuilder("token code").setScope("my_scope").build()
                                    var authResp = AuthorizationResponse_Builder(authReq)
                                                    .setAccessToken(TestValues.TEST_ACCESS_TOKEN)
                                                    .setAccessTokenExpirationTime(TWO_MINUTES)
                                                    .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                                                    .setState(authReq.state)
                                                    .build()
                                    var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
                                    var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)

                                    var currentTime = 1000 // 毫秒
                                    if (state.getNeedsTokenRefresh(time: currentTime) == false) {
                                        resultMessage = "方法:testGetNeedsTokenRefresh01 =====> true"
                                    } else {
                                        resultMessage = "方法:testGetNeedsTokenRefresh01 =====> false"
                                    }

                                    currentTime = TWO_MINUTES - AuthState.EXPIRY_TIME_TOLERANCE_MS - 1
                                    if (state.getNeedsTokenRefresh(time: currentTime) == false) {
                                        resultMessage = "方法:testGetNeedsTokenRefresh02 =====> true"
                                    } else {
                                        resultMessage = "方法:testGetNeedsTokenRefresh02 =====> false"
                                    }

                                    currentTime = TWO_MINUTES - AuthState.EXPIRY_TIME_TOLERANCE_MS
                                    if (state.getNeedsTokenRefresh(time: currentTime)) {
                                        resultMessage = "方法:testGetNeedsTokenRefresh03 =====> true"
                                    } else {
                                        resultMessage = "方法:testGetNeedsTokenRefresh03 =====> false"
                                    }

                                    currentTime = TWO_MINUTES - AuthState.EXPIRY_TIME_TOLERANCE_MS + ONE_SECOND
                                    if (state.getNeedsTokenRefresh(time: currentTime)) {
                                        resultMessage = "方法:testGetNeedsTokenRefresh04 =====> true"
                                    } else {
                                        resultMessage = "方法:testGetNeedsTokenRefresh04 =====> false"
                                    }

                                    currentTime = TWO_MINUTES
                                    if (state.getNeedsTokenRefresh(time: currentTime)) {
                                        resultMessage = "方法:testGetNeedsTokenRefresh05 =====> true"
                                    } else {
                                        resultMessage = "方法:testGetNeedsTokenRefresh05 =====> false"
                                    }

                                    currentTime = TWO_MINUTES + ONE_SECOND
                                    if (state.getNeedsTokenRefresh(time: currentTime)) {
                                        resultMessage = "方法:testGetNeedsTokenRefresh06 =====> true"
                                    } else {
                                        resultMessage = "方法:testGetNeedsTokenRefresh06 =====> false"
                                    }
                            }

                        Button("testSetNeedsTokenRefresh")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testSetNeedsTokenRefresh")
                            .onClick {
                                =>
                                    var authReq = TestValues.getMinimalAuthRequestBuilder("token code").setScope("my_scope").build()
                                    var authResp = AuthorizationResponse_Builder(authReq)
                                                    .setAccessToken(TestValues.TEST_ACCESS_TOKEN)
                                                    .setAccessTokenExpirationTime(TWO_MINUTES)
                                                    .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                                                    .setState(authReq.state)
                                                    .build()
                                    var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
                                    var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)
                                    var currentTime = TWO_MINUTES
                                    if (state.getNeedsTokenRefresh(time: currentTime) == false) {
                                        resultMessage = "方法:testSetNeedsTokenRefresh01 =====> true"
                                    } else {
                                        resultMessage = "方法:testSetNeedsTokenRefresh01 =====> false"
                                    }

                                    state.setNeedsTokenRefresh(true)
                                    if (state.getNeedsTokenRefresh(time: currentTime) == false) {
                                        resultMessage = "方法:testSetNeedsTokenRefresh02 =====> true"
                                    } else {
                                        resultMessage = "方法:testSetNeedsTokenRefresh02 =====> false"
                                    }
                            }
                        // TODO:
                        Button("testPerformActionWithFreshTokens")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testPerformActionWithFreshTokens")
                            .onClick {
                                =>
                                    var authReq = TestValues.getMinimalAuthRequestBuilder("id_token token code").setScope("my_scope").build()
                                    var authResp = AuthorizationResponse_Builder(authReq)
                                                    .setAccessToken(TestValues.TEST_ACCESS_TOKEN)
                                                    .setAccessTokenExpirationTime(TWO_MINUTES)
                                                    .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                                                    .setState(authReq.state)
                                                    .setIdToken(TestValues.TEST_ID_TOKEN)
                                                    .build()
                                    var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
                                    var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)

                                    var service = AuthorizationService()
                                    func testMethod(flag: Bool): Unit {
                                        if (flag) {
                                            resultMessage = "方法:testPerformActionWithFreshTokens01 =====> true"
                                        } else {
                                            resultMessage = "方法:testPerformActionWithFreshTokens01 =====> false"
                                        }
                                    }
                                    state.performActionWithFreshTokens(service, testAction(testMethod))
                                    
                                    try {
                                        resultMessage = "方法:testPerformActionWithFreshTokens02 =====> false"
                                    	state.performActionWithFreshTokens(Option<AuthorizationService>.None, testAction(testMethod))
                                    } catch (e: NoneValueException) {
                                    	resultMessage = "方法:testPerformActionWithFreshTokens02 =====> true"
                                    }

                                    try {
                                        resultMessage = "方法:testPerformActionWithFreshTokens03 =====> false"
                                    	state.performActionWithFreshTokens(service, Option<ClientAuthentication>.None, testAction(testMethod))
                                    } catch (e: NoneValueException) {
                                    	resultMessage = "方法:testPerformActionWithFreshTokens03 =====> true"
                                    }

                                    try {
                                        resultMessage = "方法:testPerformActionWithFreshTokens04 =====> false"
                                    	state.performActionWithFreshTokens(service, Option<AuthStateAction>.None)
                                    } catch (e: NoneValueException) {
                                    	resultMessage = "方法:testPerformActionWithFreshTokens04 =====> true"
                                    }
                            }
    //
    //                    Button("testPerformActionWithFreshTokens_afterTokenExpiration")
    //                        .fontSize(10).width(100.percent).margin(2)
    //                        .id("testPerformActionWithFreshTokens_afterTokenExpiration")
    //                        .onClick {
    //                            => // TODO:
    //                                resultMessage = "方法:testPerformActionWithFreshTokens_afterTokenExpiration =====> true"
    //                        }
    //
    //                    Button("testPerformActionWithFreshToken_afterTokenExpiration_multipleActions")
    //                        .fontSize(10).width(100.percent).margin(2)
    //                        .id("testPerformActionWithFreshToken_afterTokenExpiration_multipleActions")
    //                        .onClick {
    //                            => // TODO:
    //                                resultMessage = "方法:testPerformActionWithFreshToken_afterTokenExpiration_multipleActions =====> true"
    //                        }

                        Button("testJsonSerialization")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testJsonSerialization")
                            .onClick {
                                =>
                                    var authReq = TestValues.getMinimalAuthRequestBuilder("id_token token code")
                                                    .setScopes([AuthorizationRequest_Scope.OPENID,
                                                                AuthorizationRequest_Scope.EMAIL,
                                                                AuthorizationRequest_Scope.PROFILE])
                                                    .build()
                                    var authResp = AuthorizationResponse_Builder(authReq)
                                                    .setAccessToken(TestValues.TEST_ACCESS_TOKEN)
                                                    .setIdToken(TestValues.TEST_ID_TOKEN)
                                                    .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                                                    .setState(authReq.state)
                                                    .build()

                                    var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
                                    var regResp = TestValues.getTestRegistrationResponse()
                                    var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)
                                    state.update(regResp)

                                    var jsonString = state.jsonSerializeString()
                                    resultMessage = "============> jsonString${jsonString}"
                                    var restoredState = AuthState.jsonDeserialize(jsonString)

                                    if (restoredState.isAuthorized() == state.isAuthorized()) {
                                        resultMessage = "方法:testJsonSerialization01 =====> true"
                                    } else {
                                        resultMessage = "方法:testJsonSerialization01 =====> false"
                                    }

                                    if (restoredState.getAccessToken() == state.getAccessToken()) {
                                        resultMessage = "方法:testJsonSerialization02 =====> true"
                                    } else {
                                        resultMessage = "方法:testJsonSerialization02 =====> false"
                                    }

                                    if (restoredState.getAccessTokenExpirationTime() == state.getAccessTokenExpirationTime()) {
                                        resultMessage = "方法:testJsonSerialization03 =====> true"
                                    } else {
                                        resultMessage = "方法:testJsonSerialization03 =====> false"
                                    }

                                    if (restoredState.getIdToken() == state.getIdToken()) {
                                        resultMessage = "方法:testJsonSerialization04 =====> true"
                                    } else {
                                        resultMessage = "方法:testJsonSerialization04 =====> false"
                                    }

                                    if (restoredState.getRefreshToken() == state.getRefreshToken()) {
                                        resultMessage = "方法:testJsonSerialization05 =====> true"
                                    } else {
                                        resultMessage = "方法:testJsonSerialization05 =====> false"
                                    }

                                    if (restoredState.getScope() == state.getScope()) {
                                        resultMessage = "方法:testJsonSerialization06 =====> true"
                                    } else {
                                        resultMessage = "方法:testJsonSerialization06 =====> false"
                                    }

                                    var currentTime = 0
                                    if (restoredState.getNeedsTokenRefresh(time: currentTime) ==
                                        state.getNeedsTokenRefresh(time: currentTime)) {
                                        resultMessage = "方法:testJsonSerialization07 =====> true"
                                    } else {
                                        resultMessage = "方法:testJsonSerialization07 =====> false"
                                    }

                                    if (restoredState.getClientSecret() == state.getClientSecret()) {
                                        resultMessage = "方法:testJsonSerialization08 =====> true"
                                    } else {
                                        resultMessage = "方法:testJsonSerialization08 =====> false"
                                    }

                                    if (restoredState.hasClientSecretExpired(time: currentTime) ==
                                        state.hasClientSecretExpired(time: currentTime)) {
                                        resultMessage = "方法:testJsonSerialization09 =====> true"
                                    } else {
                                        resultMessage = "方法:testJsonSerialization09 =====> false"
                                    }

                            }

                        Button("testJsonSerialization_doesNotChange")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testJsonSerialization_doesNotChange")
                            .onClick {
                                =>
                                    var authReq = TestValues.getMinimalAuthRequestBuilder("id_token token code")
                                                    .setScopes([AuthorizationRequest_Scope.OPENID,
                                                                AuthorizationRequest_Scope.EMAIL,
                                                                AuthorizationRequest_Scope.PROFILE])
                                                    .build()
                                    var authResp = AuthorizationResponse_Builder(authReq)
                                                    .setAccessToken(TestValues.TEST_ACCESS_TOKEN)
                                                    .setIdToken(TestValues.TEST_ID_TOKEN)
                                                    .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                                                    .setState(authReq.state)
                                                    .build()

                                    var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
                                    var regResp = TestValues.getTestRegistrationResponse()
                                    var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)
                                    state.update(regResp)

                                    var firstOutput = state.jsonSerializeString()
                                    var secondOutput = AuthState.jsonDeserialize(firstOutput).jsonSerializeString()

                                    if (secondOutput == firstOutput) {
                                        resultMessage = "方法:testJsonSerialization_doesNotChange =====> true"
                                    } else {
                                        resultMessage = "方法:testJsonSerialization_doesNotChange =====> false"
                                    }

                            }

                        Button("testJsonSerialization_withException")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testJsonSerialization_withException")
                            .onClick {
                                =>
                                    var state = AuthState(Option<AuthorizationResponse>.None, AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST)
                                    var restored = AuthState.jsonDeserialize(state.jsonSerializeString())

                                    if (state.getAuthorizationException().isNone() || restored.getAuthorizationException().isNone()) {
                                        resultMessage = "方法:testJsonSerialization_withException01 =====> false"
                                        return
                                    }

                                    if (state.getAuthorizationException().getOrThrow().equals(restored.getAuthorizationException().getOrThrow())) {
                                        resultMessage = "方法:testJsonSerialization_withException02 =====> true"
                                    } else {
                                        resultMessage = "方法:testJsonSerialization_withException02 =====> false"
                                    }

                            }

                        Button("testHasClientSecretExpired")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testHasClientSecretExpired")
                            .onClick {
                                =>
                                    var regResp = TestValues.getTestRegistrationResponseBuilder()
                                                    .setClientSecret(TestValues.TEST_CLIENT_SECRET)
                                                    .setClientSecretExpiresAt(TWO_MINUTES)
                                                    .build()
                                    var state =  AuthState(regResp)
                                    var currentTime = ONE_SECOND // 毫秒
                                    if (state.hasClientSecretExpired(time: currentTime) == false) {
                                        resultMessage = "方法:testHasClientSecretExpired01 =====> true"
                                    } else {
                                        resultMessage = "方法:testHasClientSecretExpired01 =====> false"
                                    }

                                    currentTime = TWO_MINUTES // 毫秒
                                    if (state.hasClientSecretExpired(time: currentTime)) {
                                        resultMessage = "方法:testHasClientSecretExpired02 =====> true"
                                    } else {
                                        resultMessage = "方法:testHasClientSecretExpired02 =====> false"
                                    }

                                    currentTime = TWO_MINUTES + ONE_SECOND // 毫秒
                                    if (state.hasClientSecretExpired(time: currentTime)) {
                                        resultMessage = "方法:testHasClientSecretExpired02 =====> true"
                                    } else {
                                        resultMessage = "方法:testHasClientSecretExpired02 =====> false"
                                    }
                            }

                        Button("testCreateRequiredClientAuthentication_withoutClientCredentials")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testCreateRequiredClientAuthentication_withoutClientCredentials")
                            .onClick {
                                =>
                                    var regResp = TestValues.getTestRegistrationResponseBuilder().build()
                                    var state =  AuthState(regResp)
                                    if (state.getClientAuthentication() is NoClientAuthentication) {
                                        resultMessage = "方法:testCreateRequiredClientAuthentication_withoutClientCredentials =====> true"
                                    } else {
                                        resultMessage = "方法:testCreateRequiredClientAuthentication_withoutClientCredentials =====> false"
                                    }
                            }

                        Button("testCreateRequiredClientAuthentication_withoutTokenEndpointAuthMethod")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testCreateRequiredClientAuthentication_withoutTokenEndpointAuthMethod")
                            .onClick {
                                =>
                                    var regResp = TestValues.getTestRegistrationResponseBuilder().setClientSecret(TestValues.TEST_CLIENT_SECRET).build()
                                    var state =  AuthState(regResp)
                                    if (state.getClientAuthentication() is ClientSecretBasic) {
                                        resultMessage = "方法:testCreateRequiredClientAuthentication_withoutTokenEndpointAuthMethod =====> true"
                                    } else {
                                        resultMessage = "方法:testCreateRequiredClientAuthentication_withoutTokenEndpointAuthMethod =====> false"
                                    }
                            }

                        Button("testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodNone")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodNone")
                            .onClick {
                                =>
                                    var regResp = TestValues.getTestRegistrationResponseBuilder()
                                                    .setClientSecret(TestValues.TEST_CLIENT_SECRET)
                                                    .setTokenEndpointAuthMethod("none")
                                                    .build()
                                    var state =  AuthState(regResp)
                                    if (state.getClientAuthentication() is NoClientAuthentication) {
                                        resultMessage = "方法:testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodNone =====> true"
                                    } else {
                                        resultMessage = "方法:testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodNone =====> false"
                                    }
                            }

                        Button("testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodBasic")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodBasic")
                            .onClick {
                                =>
                                    var regResp = TestValues.getTestRegistrationResponseBuilder()
                                                    .setClientSecret(TestValues.TEST_CLIENT_SECRET)
                                                    .setTokenEndpointAuthMethod(ClientSecretBasic.NAME)
                                                    .build()
                                    var state =  AuthState(regResp)
                                    if (state.getClientAuthentication() is ClientSecretBasic) {
                                        resultMessage = "方法:testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodBasic =====> true"
                                    } else {
                                        resultMessage = "方法:testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodBasic =====> false"
                                    }
                            }

                        Button("testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodPost")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodPost")
                            .onClick {
                                =>
                                    var regResp = TestValues.getTestRegistrationResponseBuilder()
                                                    .setClientSecret(TestValues.TEST_CLIENT_SECRET)
                                                    .setTokenEndpointAuthMethod(ClientSecretPost.NAME)
                                                    .build()
                                    var state =  AuthState(regResp)
                                    if (state.getClientAuthentication() is ClientSecretPost) {
                                        resultMessage = "方法:testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodPost =====> true"
                                    } else {
                                        resultMessage = "方法:testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodPost =====> false"
                                    }
                            }

                        Button("testCreateRequiredClientAuthentication_withUnknownTokenEndpointAuthMethod")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testCreateRequiredClientAuthentication_withUnknownTokenEndpointAuthMethod")
                            .onClick {
                                =>
                                    var regResp = TestValues.getTestRegistrationResponseBuilder()
                                                    .setClientSecret(TestValues.TEST_CLIENT_SECRET)
                                                    .setTokenEndpointAuthMethod("unknown")
                                                    .build()
                                    var state =  AuthState(regResp)
                                    try {
                                        state.getClientAuthentication()
                                        resultMessage = "方法:testCreateRequiredClientAuthentication_withUnknownTokenEndpointAuthMethod =====> false"
                                    } catch (e: IllegalArgumentException) {
                                        resultMessage = "方法:testCreateRequiredClientAuthentication_withUnknownTokenEndpointAuthMethod =====> true"
                                    }
                            }
                     }.width(50.percent).height(100.percent)
                }
            }
        }
    }
}

class testAction <: AuthStateAction {

    private var returnFun: (flag: Bool) -> Unit

    public init(rFun: (flag: Bool) -> Unit) {
        returnFun = rFun
    }

    public func execute(accessToken: String, idToken: String, ex: ?AuthorizationException): Unit {
        if (ex.isSome()) {
        	returnFun(true)
        } else {
        	returnFun(false)
        }
    }
}