/**
 * Created on 2025/10/22
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog

import std.collection.*
import stdx.encoding.json.*

import appauth.*
import ohos.system_date_time.SystemDateTime

@Entry
@Component
public class TestAuthState {
    private let TWO_MINUTES_MS: Int64 = 120000 // 单位ms
    private let TWO_MINUTES: Int64 = 120 // 单位s

    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {

        test01_InitialServiceConfig()
        test02_InitialState()
        test03_InitialState_fromAuthorizationResponse()
        test04_InitialState_fromAuthorizationException()
        test05_InitialState_fromAuthorizationResponse_withModifiedScope()
        test06_InitialState_fromAuthorizationResponseAndTokenResponse()
        test07_InitialState_fromRegistrationResponse()
        test08_Constructor_withAuthResponseAndException()
        test09_Update_authResponseWithException_authErrorType()
        test10_Update_authResponseWithException_ignoredErrorType()
        test11_Update_tokenResponseWithException_tokenErrorType()
        test12_Update_withAuthResponseAndException()
        test13_Update_withTokenResponseAndException()
        test14_GetAccessToken_fromAuthResponse()
        test15_GetAccessToken_fromTokenResponse()
        test16_GetIdToken_fromAuthResponse()
        test17_GetIdToken_fromTokenResponse()
        test18_CreateTokenRefreshRequest()
        test19_GetNeedsTokenRefresh()
        test20_SetNeedsTokenRefresh()
        test21_PerformActionWithFreshTokens()
        test22_update()
        test23_JsonSerialization()
        test24_JsonSerialization()
        test25_JsonSerialization_doesNotChange()
        test26_JsonSerialization_withException()
        test27_HasClientSecretExpired()
        test28_CreateRequiredClientAuthentication_withoutClientCredentials()
        test29_CreateRequiredClientAuthentication_withoutTokenEndpointAuthMethod()
        test30_CreateRequiredClientAuthentication_withTokenEndpointAuthMethodNone()
        test31_CreateRequiredClientAuthentication_withTokenEndpointAuthMethodBasic()
        test32_CreateRequiredClientAuthentication_withTokenEndpointAuthMethodPost()
        test33_CreateRequiredClientAuthentication_withUnknownTokenEndpointAuthMethod()

        testEndfunc()
    }

    // 用例执行完成后处理返回值
    func testEndfunc(): Unit {
        // 把testResultArray处理成json格式
        var tmpMap = HashMap<String, JsonValue>()
        var keys = testResultMap.keys()
        for (key in keys) {
        	tmpMap.add(key, JsonBool(testResultMap.get(key).getOrThrow()))
        }
        testResultString = JsonObject(tmpMap).toString()
        Hilog.error(777, "TestUI", "testResultString ------------> ${testResultString}")
    }

    func build() {
        Column {
            Button("全部测试")
                .fontSize(20).width(100.percent).margin(2)
                .id("testStart")
                .onClick {
                    =>
                        spawn {
        	                testMainFunc()
                        }
                }

            Button("单独测试")
                .fontSize(20).width(100.percent).margin(2)
                .onClick {
                    =>
                        test19_GetNeedsTokenRefresh()
                }

            Scroll() {
                Text(testResultString).id("testResultString").width(100.percent).fontSize(10)
            }
        }.width(100.percent).height(100.percent)
    }

    func test01_InitialServiceConfig(): Unit  {
    	var state = AuthState(TestValues.getTestServiceConfig())

        testResultMap.add("test01_InitialServiceConfig_1", state.getLastAuthorizationResponse().isNone())
        testResultMap.add("test01_InitialServiceConfig_2", state.getLastTokenResponse().isNone())
        testResultMap.add("test01_InitialServiceConfig_3", state.getLastRegistrationResponse().isNone())
    }

    func test02_InitialState(): Unit  {
        var state = AuthState()

        testResultMap.add("test02_InitialState_1", state.getAccessToken().isEmpty())
        testResultMap.add("test02_InitialState_2", state.getAccessTokenExpirationTime() == -1)
        testResultMap.add("test02_InitialState_3", state.getIdToken().isEmpty())
        testResultMap.add("test02_InitialState_4", state.getRefreshToken().isEmpty())
        testResultMap.add("test02_InitialState_5", state.getLastAuthorizationResponse().isNone())
        testResultMap.add("test02_InitialState_6", state.getLastTokenResponse().isNone())
        testResultMap.add("test02_InitialState_7", state.getLastRegistrationResponse().isNone())
        testResultMap.add("test02_InitialState_8", state.getScope().isEmpty())
        testResultMap.add("test02_InitialState_9", state.getScopeSet().isEmpty())
    }

    func test03_InitialState_fromAuthorizationResponse(): Unit  {
        var authCodeRequest: AuthorizationRequest = TestValues.getTestAuthRequest()
        var resp: AuthorizationResponse = TestValues.getTestAuthResponse()
        var state = AuthState(resp, Option<AuthorizationException>.None)

        testResultMap.add("test03_InitialState_fromAuthorizationResponse_1", state.isAuthorized() == false)
        testResultMap.add("test03_InitialState_fromAuthorizationResponse_2", state.getAccessToken().isEmpty())
        testResultMap.add("test03_InitialState_fromAuthorizationResponse_3", state.getAccessTokenExpirationTime() == -1)
        testResultMap.add("test03_InitialState_fromAuthorizationResponse_4", state.getIdToken().isEmpty())
        testResultMap.add("test03_InitialState_fromAuthorizationResponse_5", state.getRefreshToken().isEmpty())
        testResultMap.add("test03_InitialState_fromAuthorizationResponse_6", state.getAuthorizationException().isNone())
        testResultMap.add("test03_InitialState_fromAuthorizationResponse_7", state.getLastAuthorizationResponse().isSome())
        testResultMap.add("test03_InitialState_fromAuthorizationResponse_8", state.getLastTokenResponse().isNone())
        testResultMap.add("test03_InitialState_fromAuthorizationResponse_9", state.getScope().contains(AuthorizationRequest_Scope.OPENID))
        testResultMap.add("test03_InitialState_fromAuthorizationResponse_9", state.getScope().contains(AuthorizationRequest_Scope.EMAIL))
        testResultMap.add("test03_InitialState_fromAuthorizationResponse_10", state.getScopeSet().size == 2)
    }

    func test04_InitialState_fromAuthorizationException(): Unit  {
        var state = AuthState(Option<AuthorizationResponse>.None, AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED)
        var ex = state.getAuthorizationException().getOrThrow()

        testResultMap.add("test04_InitialState_fromAuthorizationException_1", state.isAuthorized() == false)
        testResultMap.add("test04_InitialState_fromAuthorizationException_2", state.getAccessToken().isEmpty())
        testResultMap.add("test04_InitialState_fromAuthorizationException_3", state.getAccessTokenExpirationTime() == -1)
        testResultMap.add("test04_InitialState_fromAuthorizationException_4", state.getIdToken().isEmpty())
        testResultMap.add("test04_InitialState_fromAuthorizationException_5", state.getRefreshToken().isEmpty())
        testResultMap.add("test04_InitialState_fromAuthorizationException_6", ex.equals(AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED))
        testResultMap.add("test04_InitialState_fromAuthorizationException_7", state.getLastAuthorizationResponse().isNone())
        testResultMap.add("test04_InitialState_fromAuthorizationException_8", state.getLastTokenResponse().isNone())
        testResultMap.add("test04_InitialState_fromAuthorizationException_9", state.getScope().isEmpty())
        testResultMap.add("test04_InitialState_fromAuthorizationException_10", state.getScopeSet().isEmpty())
    }

    func test05_InitialState_fromAuthorizationResponse_withModifiedScope(): Unit  {
        var resp: AuthorizationResponse = TestValues.getTestAuthResponse()
        var state = AuthState(resp, Option<AuthorizationException>.None)

        testResultMap.add("test05_InitialState_fromAuthorizationResponse_withModifiedScope_1", state.getScope().contains(resp.scope))
        testResultMap.add("test05_InitialState_fromAuthorizationResponse_withModifiedScope_2", state.getScopeSet().contains(all: resp.getScopeSet()))
    }

    func test06_InitialState_fromAuthorizationResponseAndTokenResponse(): Unit  {
        var authResp: AuthorizationResponse = TestValues.getTestAuthResponse()
        var tokenResp: TokenResponse = TestValues.getTestAuthCodeExchangeResponse()
        var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)

        testResultMap.add("test06_InitialState_fromAuthorizationResponseAndTokenResponse_1", state.getAccessToken().isEmpty())
        testResultMap.add("test06_InitialState_fromAuthorizationResponseAndTokenResponse_2", state.getAccessTokenExpirationTime() == -1)
        testResultMap.add("test06_InitialState_fromAuthorizationResponseAndTokenResponse_3", state.getIdToken().isEmpty())
        testResultMap.add("test06_InitialState_fromAuthorizationResponseAndTokenResponse_4", state.getRefreshToken() == TestValues.TEST_REFRESH_TOKEN)
        testResultMap.add("test06_InitialState_fromAuthorizationResponseAndTokenResponse_5", state.getLastAuthorizationResponse().getOrThrow() is AuthorizationResponse)
        testResultMap.add("test06_InitialState_fromAuthorizationResponseAndTokenResponse_6", state.getLastTokenResponse().getOrThrow() is TokenResponse)
        testResultMap.add("test06_InitialState_fromAuthorizationResponseAndTokenResponse_7", state.getLastRegistrationResponse().isNone())
        testResultMap.add("test06_InitialState_fromAuthorizationResponseAndTokenResponse_8", state.getScope() == authResp.request.scope)
        testResultMap.add("test06_InitialState_fromAuthorizationResponseAndTokenResponse_9", state.getScopeSet().contains(all: authResp.request.getScopeSet()))
    }

    func test07_InitialState_fromRegistrationResponse(): Unit  {
        var regResp: RegistrationResponse = TestValues.getTestRegistrationResponse()
        var state = AuthState(regResp)

        testResultMap.add("test07_InitialState_fromRegistrationResponse_1", state.isAuthorized() == false)
        testResultMap.add("test07_InitialState_fromRegistrationResponse_2", state.getAccessToken().isEmpty())
        testResultMap.add("test07_InitialState_fromRegistrationResponse_3", state.getAccessTokenExpirationTime() == -1)
        testResultMap.add("test07_InitialState_fromRegistrationResponse_4", state.getIdToken().isEmpty())
        testResultMap.add("test07_InitialState_fromRegistrationResponse_5", state.getRefreshToken().isEmpty())
        testResultMap.add("test07_InitialState_fromRegistrationResponse_6", state.getAuthorizationException().isNone())
        testResultMap.add("test07_InitialState_fromRegistrationResponse_7", state.getLastAuthorizationResponse().isNone())
        testResultMap.add("test07_InitialState_fromRegistrationResponse_8", state.getLastTokenResponse().isNone())
        testResultMap.add("test07_InitialState_fromRegistrationResponse_9", state.getLastRegistrationResponse().getOrThrow() is RegistrationResponse)
        testResultMap.add("test07_InitialState_fromRegistrationResponse_10", state.getScope().isEmpty())
        testResultMap.add("test07_InitialState_fromRegistrationResponse_11", state.getScopeSet().isEmpty())
    }

    func test08_Constructor_withAuthResponseAndException(): Unit  {
        var state = AuthState(TestValues.getTestAuthResponse(), AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED)

        testResultMap.add("test08_Constructor_withAuthResponseAndException", true)
    }

    func test09_Update_authResponseWithException_authErrorType(): Unit {
        var state = AuthState()
        state.update(Option<AuthorizationResponse>.None, AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED)

        testResultMap.add("test09_Update_authResponseWithException_authErrorType", state.getAuthorizationException().getOrThrow().equals(AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED))
    }

    func test10_Update_authResponseWithException_ignoredErrorType(): Unit  {
        var state = AuthState()
        state.update(Option<AuthorizationResponse>.None, AuthorizationException.GENERAL_ERRORS_USER_CANCELED_AUTH_FLOW)
        // GENERAL系列的异常，typeValue是TYPE_GENERAL_ERROR，不能用AuthorizationResponse去调用更新，update方法中有拦截判定
        testResultMap.add("test10_Update_authResponseWithException_ignoredErrorType", state.getAuthorizationException().isNone())
    }

    func test11_Update_tokenResponseWithException_tokenErrorType(): Unit  {
        var state = AuthState()
        state.update(Option<TokenResponse>.None, AuthorizationException.TOKEN_REQUEST_ERRORS_UNAUTHORIZED_CLIENT)

        testResultMap.add("test11_Update_tokenResponseWithException_tokenErrorType", state.getAuthorizationException().getOrThrow().equals(AuthorizationException.TOKEN_REQUEST_ERRORS_UNAUTHORIZED_CLIENT))
    }

    func test12_Update_withAuthResponseAndException(): Unit  {
        var state = AuthState()
        state.update(TestValues.getTestAuthResponse(), AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED)
        testResultMap.add("test12_Update_withAuthResponseAndException", true)
    }

    func test13_Update_withTokenResponseAndException(): Unit  {
        var state = AuthState(TestValues.getTestAuthResponse(), Option<AuthorizationException>.None)
        state.update(TestValues.getTestAuthCodeExchangeResponse(), AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_ACCESS_DENIED)
        testResultMap.add("test13_Update_withTokenResponseAndException", true)
    }

    func test14_GetAccessToken_fromAuthResponse(): Unit  {
        var authReq = TestValues.getMinimalAuthRequestBuilder("code token").setScope(AuthorizationRequest_Scope.EMAIL).build()
        var authResp = AuthorizationResponse_Builder(authReq)
                        .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                        .setAccessToken(TestValues.TEST_ACCESS_TOKEN)
                        .setState(authReq.state)
                        .build()
        var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
        var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)

        testResultMap.add("test14_GetAccessToken_fromAuthResponse", state.getAccessToken() == authResp.accessToken)
    }

    func test15_GetAccessToken_fromTokenResponse(): Unit  {
        var authReq = TestValues.getMinimalAuthRequestBuilder("code token").setScope(AuthorizationRequest_Scope.EMAIL).build()
        var authResp = AuthorizationResponse_Builder(authReq)
                        .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                        .setAccessToken("older_token")
                        .setState(authReq.state)
                        .build()
        var tokenResp = TestValues.getTestAuthCodeExchangeResponseBuilder().setAccessToken("newer_token").setScope("token_scope").build()
        var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)
        testResultMap.add("test15_GetAccessToken_fromTokenResponse_1", state.getAccessToken() == tokenResp.accessToken)

        state.update(tokenResp, Option<AuthorizationException>.None)
        try {
            state.createTokenRefreshRequest()
            testResultMap.add("test15_GetAccessToken_fromTokenResponse_2", false)
        } catch (e: IllegalStateException) {
            testResultMap.add("test15_GetAccessToken_fromTokenResponse_2", true)
        }
    }

    func test16_GetIdToken_fromAuthResponse(): Unit  {
        var authReq = TestValues.getMinimalAuthRequestBuilder("code id_token").setScope(AuthorizationRequest_Scope.EMAIL).build()
        var authResp = AuthorizationResponse_Builder(authReq)
                        .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                        .setIdToken(TestValues.TEST_ID_TOKEN)
                        .setState(authReq.state)
                        .build()
        var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
        var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)
        testResultMap.add("test16_GetIdToken_fromAuthResponse", state.getIdToken() == authResp.idToken)
    }

    func test17_GetIdToken_fromTokenResponse(): Unit  {
        var authReq = TestValues.getMinimalAuthRequestBuilder("code id_token").setScope(AuthorizationRequest_Scope.EMAIL).build()
        var authResp = AuthorizationResponse_Builder(authReq)
                        .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                        .setIdToken("older.token.value")
                        .setState(authReq.state)
                        .build()
        var tokenResp = TestValues.getTestAuthCodeExchangeResponseBuilder().setIdToken("newer.token.value").build()
        var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)

        testResultMap.add("test17_GetIdToken_fromTokenResponse", state.getIdToken() == tokenResp.idToken)
    }

    func test18_CreateTokenRefreshRequest(): Unit  {
        var authResp = TestValues.getTestAuthResponse()
        var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
        var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)
        var request = state.createTokenRefreshRequest()
        var uriString01 = request.configuration.tokenEndpoint
        var uriString02 = state.getAuthorizationServiceConfiguration().getOrThrow().tokenEndpoint

        testResultMap.add("test18_CreateTokenRefreshRequest_1", uriString01.isSome())
        testResultMap.add("test18_CreateTokenRefreshRequest_2", uriString02.isSome())
        testResultMap.add("test18_CreateTokenRefreshRequest_3", uriString01.getOrThrow().toString() == uriString02.getOrThrow().toString())
        testResultMap.add("test18_CreateTokenRefreshRequest_4", request.clientId == authResp.request.clientId)
        testResultMap.add("test18_CreateTokenRefreshRequest_5", request.grantType == GrantTypeValues.REFRESH_TOKEN)
        testResultMap.add("test18_CreateTokenRefreshRequest_6", request.refreshToken == state.getRefreshToken())
    }

    func test19_GetNeedsTokenRefresh(): Unit  {
        var authReq = TestValues.getMinimalAuthRequestBuilder("token code").setScope("my_scope").build()
        var authResp = AuthorizationResponse_Builder(authReq)
                        .setAccessToken(TestValues.TEST_ACCESS_TOKEN)
                        .setAccessTokenExpiresIn(TWO_MINUTES)
                        .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                        .setState(authReq.state)
                        .build()
        var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
        var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)

        // getNeedsTokenRefresh 入参是模拟当前系统的时间，如果超过设置时的入参秒数+系统时间，就显示过期
        var currentTime = SystemDateTime.getTime() // 当前系统时间，小于 TWO_MINUTES + 设置时的系统时间 不需要刷新
        testResultMap.add("test19_GetNeedsTokenRefresh_1", state.getNeedsTokenRefresh(time: currentTime) == false)

        currentTime = SystemDateTime.getTime() + TWO_MINUTES_MS // 当前系统时间 + TWO_MINUTES， 大于TWO_MINUTES + 设置时的系统时间 需要刷新
        testResultMap.add("test19_GetNeedsTokenRefresh_2", state.getNeedsTokenRefresh(time: currentTime))

        currentTime = SystemDateTime.getTime() + AuthState.EXPIRY_TIME_TOLERANCE_MS // AuthState.EXPIRY_TIME_TOLERANCE_MS值60s，在令牌剩余时间小于60s时，视为已过期
        // 当前系统时间 + AuthState.EXPIRY_TIME_TOLERANCE_MS， 大于TWO_MINUTES + 设置时的系统时间 + 临界60s 需要刷新
        testResultMap.add("test19_GetNeedsTokenRefresh_3", state.getNeedsTokenRefresh(time: currentTime))
    }

    func test20_SetNeedsTokenRefresh(): Unit  {
        var authReq = TestValues.getMinimalAuthRequestBuilder("token code").setScope("my_scope").build()
        var authResp = AuthorizationResponse_Builder(authReq)
                        .setAccessToken(TestValues.TEST_ACCESS_TOKEN)
                        .setAccessTokenExpiresIn(TWO_MINUTES)
                        .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
                        .setState(authReq.state)
                        .build()
        var tokenResp = TestValues.getTestAuthCodeExchangeResponse()
        var state = AuthState(authResp, tokenResp, Option<AuthorizationException>.None)

        var currentTime = SystemDateTime.getTime()
        testResultMap.add("test20_SetNeedsTokenRefresh_1", !state.getNeedsTokenRefresh(time: currentTime))

        state.setNeedsTokenRefresh(true)
        testResultMap.add("test20_SetNeedsTokenRefresh_2", state.getNeedsTokenRefresh(time: currentTime))
    }

    func test21_PerformActionWithFreshTokens(): Unit  {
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
            testResultMap.add("test21_PerformActionWithFreshTokens_1", flag)
        }
        state.performActionWithFreshTokens(service, testAction(testMethod))
        state.performActionWithFreshTokens(service, NoClientAuthentication.INSTANCE, testAction(testMethod))
        state.update(authResp, Option<AuthorizationException>.None)

        try {
            state.performActionWithFreshTokens(Option<AuthorizationService>.None, testAction(testMethod))
            testResultMap.add("test21_PerformActionWithFreshTokens_2", false)
        } catch (e: NoneValueException) {
            testResultMap.add("test21_PerformActionWithFreshTokens_2", true)
        }

        try {
            state.performActionWithFreshTokens(service, Option<ClientAuthentication>.None, testAction(testMethod))
            testResultMap.add("test21_PerformActionWithFreshTokens_3", false)
        } catch (e: NoneValueException) {
            testResultMap.add("test21_PerformActionWithFreshTokens_3", true)
        }

        try {
            state.performActionWithFreshTokens(service, Option<AuthStateAction>.None)
            testResultMap.add("test21_PerformActionWithFreshTokens_4", false)
        } catch (e: NoneValueException) {
            testResultMap.add("test21_PerformActionWithFreshTokens_4", true)
        }
    }

    func test22_update(): Unit  {
        var state = AuthState()
        try {
            state.update(Option<AuthorizationResponse>.None, Option<AuthorizationException>.None)
            testResultMap.add("test22_update_", false)
        } catch (e: IllegalArgumentException) {
            testResultMap.add("test22_update_", true)
        }

        try {
            state.update(Option<TokenResponse>.None, Option<AuthorizationException>.None)
            testResultMap.add("test22_update_", false)
        } catch (e: IllegalArgumentException) {
            testResultMap.add("test22_update_", true)
        }

        try {
            state.createTokenRefreshRequest()
            testResultMap.add("test22_update_", false)
        } catch (e: IllegalStateException) {
            testResultMap.add("test22_update_", true)
        }
    }

    func test23_JsonSerialization(): Unit  {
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

        var jsonObj = state.jsonSerialize()
        var jsonDer = AuthState.jsonDeserialize(jsonObj)
        testResultMap.add("test23_JsonSerialization_1", jsonObj.get("scope").isSome())

        try {
            AuthState.jsonDeserialize("")
            testResultMap.add("test23_JsonSerialization_2", false)
        } catch (e: NoneValueException) {
            testResultMap.add("test23_JsonSerialization_2", true)
        }
    }

    func test24_JsonSerialization(): Unit  {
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
        var restoredState = AuthState.jsonDeserialize(jsonString)

        testResultMap.add("test24_JsonSerialization_1", restoredState.isAuthorized() == state.isAuthorized())
        testResultMap.add("test24_JsonSerialization_2", restoredState.getAccessToken() == state.getAccessToken())
        testResultMap.add("test24_JsonSerialization_3", restoredState.getAccessTokenExpirationTime() == state.getAccessTokenExpirationTime())
        testResultMap.add("test24_JsonSerialization_4", restoredState.getIdToken() == state.getIdToken())
        testResultMap.add("test24_JsonSerialization_5", restoredState.getRefreshToken() == state.getRefreshToken())
        testResultMap.add("test24_JsonSerialization_6", restoredState.getScope() == state.getScope())

        var currentTime = 0
        testResultMap.add("test24_JsonSerialization_7", restoredState.getNeedsTokenRefresh(time: currentTime) == state.getNeedsTokenRefresh(time: currentTime))
        testResultMap.add("test24_JsonSerialization_8", restoredState.getClientSecret() == state.getClientSecret())
        testResultMap.add("test24_JsonSerialization_9", restoredState.hasClientSecretExpired(time: currentTime) == state.hasClientSecretExpired(time: currentTime))

        var state2 = AuthState()
        testResultMap.add("test24_JsonSerialization_10", state2.getClientSecret() == "")
        testResultMap.add("test24_JsonSerialization_11", state2.getClientSecretExpirationTime() == -1)
    }

    func test25_JsonSerialization_doesNotChange(): Unit  {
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

        testResultMap.add("test25_JsonSerialization_doesNotChange", secondOutput == firstOutput)
    }

    func test26_JsonSerialization_withException(): Unit  {
        var state = AuthState(Option<AuthorizationResponse>.None, AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST)
        var restored = AuthState.jsonDeserialize(state.jsonSerializeString())

        testResultMap.add("test26_JsonSerialization_withException_1", state.getAuthorizationException().isSome())
        testResultMap.add("test26_JsonSerialization_withException_2", restored.getAuthorizationException().isSome())
        testResultMap.add("test26_JsonSerialization_withException_3", state.getAuthorizationException().getOrThrow().equals(restored.getAuthorizationException().getOrThrow()))
    }

    func test27_HasClientSecretExpired(): Unit  {
        var regResp = TestValues.getTestRegistrationResponseBuilder()
                        .setClientSecret(TestValues.TEST_CLIENT_SECRET)
                        .setClientSecretExpiresAt(TWO_MINUTES)
                        .build()
        var state =  AuthState(regResp)
        var currentTime = 1000 // TWO_MINUTES是 120000ms 模拟小于设置的过期时间的系统时间
        testResultMap.add("test27_HasClientSecretExpired_1", state.hasClientSecretExpired(time: currentTime) == false)

        currentTime = SystemDateTime.getTime() // 当前系统时间，大于过期时间，已过期
        testResultMap.add("test27_HasClientSecretExpired_2", state.hasClientSecretExpired(time: currentTime))
    }

    func test28_CreateRequiredClientAuthentication_withoutClientCredentials(): Unit  {
        var regResp = TestValues.getTestRegistrationResponseBuilder().build()
        var state =  AuthState(regResp)

        testResultMap.add("test28_CreateRequiredClientAuthentication_withoutClientCredentials", state.getClientAuthentication() is NoClientAuthentication)
    }

    func test29_CreateRequiredClientAuthentication_withoutTokenEndpointAuthMethod(): Unit  {
        var regResp = TestValues.getTestRegistrationResponseBuilder().setClientSecret(TestValues.TEST_CLIENT_SECRET).build()
        var state =  AuthState(regResp)

        testResultMap.add("test29_CreateRequiredClientAuthentication_withoutTokenEndpointAuthMethod", state.getClientAuthentication() is ClientSecretBasic)
    }

    func test30_CreateRequiredClientAuthentication_withTokenEndpointAuthMethodNone(): Unit  {
        var regResp = TestValues.getTestRegistrationResponseBuilder()
                        .setClientSecret(TestValues.TEST_CLIENT_SECRET)
                        .setTokenEndpointAuthMethod("none")
                        .build()
        var state = AuthState(regResp)

        testResultMap.add("test30_CreateRequiredClientAuthentication_withTokenEndpointAuthMethodNone", state.getClientAuthentication() is NoClientAuthentication)
    }

    func test31_CreateRequiredClientAuthentication_withTokenEndpointAuthMethodBasic(): Unit  {
        var regResp = TestValues.getTestRegistrationResponseBuilder()
                        .setClientSecret(TestValues.TEST_CLIENT_SECRET)
                        .setTokenEndpointAuthMethod(ClientSecretBasic.NAME)
                        .build()
        var state =  AuthState(regResp)

        testResultMap.add("test31_CreateRequiredClientAuthentication_withTokenEndpointAuthMethodBasic", state.getClientAuthentication() is ClientSecretBasic)
    }

    func test32_CreateRequiredClientAuthentication_withTokenEndpointAuthMethodPost(): Unit  {
        var regResp = TestValues.getTestRegistrationResponseBuilder()
                        .setClientSecret(TestValues.TEST_CLIENT_SECRET)
                        .setTokenEndpointAuthMethod(ClientSecretPost.NAME)
                        .build()
        var state =  AuthState(regResp)

        testResultMap.add("test32_CreateRequiredClientAuthentication_withTokenEndpointAuthMethodPost", state.getClientAuthentication() is ClientSecretPost)
    }

    func test33_CreateRequiredClientAuthentication_withUnknownTokenEndpointAuthMethod(): Unit  {
        var regResp = TestValues.getTestRegistrationResponseBuilder()
                        .setClientSecret(TestValues.TEST_CLIENT_SECRET)
                        .setTokenEndpointAuthMethod("unknown")
                        .build()
        var state =  AuthState(regResp)
        try {
            state.getClientAuthentication()
            testResultMap.add("test33_CreateRequiredClientAuthentication_withUnknownTokenEndpointAuthMethod", false)
        } catch (e: IllegalArgumentException) {
            testResultMap.add("test33_CreateRequiredClientAuthentication_withUnknownTokenEndpointAuthMethod", true)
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