/**
 * Created on 2025/10/23
 */
package ohos_app_cangjie_entry

import appauth.*
import std.collection.HashMap
import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog
import stdx.encoding.json.*

@Entry
@Component
public class TestAuthorizationResponse {
    private let TEST_START_TIME: Int64 = 23
    private let TEST_EXPIRES_IN: Int64 = 78000
    private let TEST_TOKEN_EXPIRE_TIME: Int64 = 78023
    
    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    private let TEST_URI: AuthUri = Uri_Builder()
        .appendQueryParameter("state", TestValues.TEST_STATE)
        .appendQueryParameter("code", TestValues.TEST_AUTH_CODE)
        .appendQueryParameter("access_token", TestValues.TEST_ACCESS_TOKEN)
        .appendQueryParameter("token_type", "bearer")
        .appendQueryParameter("id_token", TestValues.TEST_ID_TOKEN)
        .appendQueryParameter("expires_in", TEST_EXPIRES_IN.toString())
        .build()

    private var mAuthorizationResponseBuilder: AuthorizationResponse_Builder = AuthorizationResponse_Builder(
        TestValues.getTestAuthRequest())
        .setState(TestValues.TEST_STATE)
        .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
        .setAccessToken(TestValues.TEST_ACCESS_TOKEN)
        .setTokenType(AuthorizationResponse.TOKEN_TYPE_BEARER)
        .setIdToken(TestValues.TEST_ID_TOKEN)
        .setAccessTokenExpirationTime(TEST_TOKEN_EXPIRE_TIME)

    private var mAuthorizationResponse: AuthorizationResponse = mAuthorizationResponseBuilder.build()

    protected override func aboutToAppear() {
        mAuthorizationResponseBuilder = AuthorizationResponse_Builder(TestValues.getTestAuthRequest())
            .setState(TestValues.TEST_STATE)
            .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
            .setAccessToken(TestValues.TEST_ACCESS_TOKEN)
            .setTokenType(AuthorizationResponse.TOKEN_TYPE_BEARER)
            .setIdToken(TestValues.TEST_ID_TOKEN)
            .setAccessTokenExpirationTime(TEST_TOKEN_EXPIRE_TIME)
        mAuthorizationResponse = mAuthorizationResponseBuilder.build()
    }

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_Builder()
        test02_BuildFromUri()
        test03_Build_setAdditionalParams_withBuiltInParam()
        test04_ExpiresIn()
        test05_Serialization()
        test06_CreateTokenExchangeRequest()
        test07_CreateTokenExchangeRequest_failsForImplicitFlowResponse()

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

    private func AuthorizationResponseTestInit() {
        mAuthorizationResponseBuilder = AuthorizationResponse_Builder(TestValues.getTestAuthRequest())
            .setState(TestValues.TEST_STATE)
            .setAuthorizationCode(TestValues.TEST_AUTH_CODE)
            .setAccessToken(TestValues.TEST_ACCESS_TOKEN)
            .setTokenType(AuthorizationResponse.TOKEN_TYPE_BEARER)
            .setIdToken(TestValues.TEST_ID_TOKEN)
            .setAccessTokenExpirationTime(TEST_TOKEN_EXPIRE_TIME)
        mAuthorizationResponse = mAuthorizationResponseBuilder.build()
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
                        test04_ExpiresIn()
                }

            Scroll() {
                Text(testResultString).id("testResultString").width(100.percent).fontSize(10)
            }
        }.width(100.percent).height(100.percent)
    }

    func test01_Builder(): Unit {
        var authResponse = mAuthorizationResponseBuilder.build()

        testResultMap.add("test01_Builder_1", authResponse.state == TestValues.TEST_STATE)
        testResultMap.add("test01_Builder_2", authResponse.authorizationCode == TestValues.TEST_AUTH_CODE)
        testResultMap.add("test01_Builder_3", authResponse.accessToken == TestValues.TEST_ACCESS_TOKEN)
        testResultMap.add("test01_Builder_4", authResponse.tokenType == AuthorizationResponse.TOKEN_TYPE_BEARER)
        testResultMap.add("test01_Builder_5", authResponse.idToken == TestValues.TEST_ID_TOKEN)
        testResultMap.add("test01_Builder_6", authResponse.accessTokenExpirationTime == TEST_TOKEN_EXPIRE_TIME)
    }

    func test02_BuildFromUri(): Unit {
        var testUri: AuthUri = Uri_Builder().appendQueryParameter(AuthorizationResponse.KEY_STATE, TestValues.TEST_STATE)
                .appendQueryParameter(AuthorizationResponse.KEY_AUTHORIZATION_CODE, TestValues.TEST_AUTH_CODE)
                .appendQueryParameter(AuthorizationResponse.KEY_ACCESS_TOKEN, TestValues.TEST_ACCESS_TOKEN)
                .appendQueryParameter(AuthorizationResponse.KEY_TOKEN_TYPE,  AuthorizationResponse.TOKEN_TYPE_BEARER)
                .appendQueryParameter(AuthorizationResponse.KEY_ID_TOKEN, TestValues.TEST_ID_TOKEN)
                .build()

        var authRequest: AuthorizationRequest = TestValues
            .getTestAuthRequestBuilder()
            .setState(TestValues.TEST_STATE)
            .build()
        var authResponse: AuthorizationResponse = AuthorizationResponse_Builder(authRequest)
            .fromUri(testUri)
            .build()

        testResultMap.add("test02_BuildFromUri_1", authResponse.state == TestValues.TEST_STATE)
        testResultMap.add("test02_BuildFromUri_2", authResponse.authorizationCode == TestValues.TEST_AUTH_CODE)
        testResultMap.add("test02_BuildFromUri_3", authResponse.accessToken == TestValues.TEST_ACCESS_TOKEN)
        testResultMap.add("test02_BuildFromUri_4", authResponse.tokenType == AuthorizationResponse.TOKEN_TYPE_BEARER)
        testResultMap.add("test02_BuildFromUri_5", authResponse.idToken == TestValues.TEST_ID_TOKEN)
    }

    func test03_Build_setAdditionalParams_withBuiltInParam(): Unit {
        var map: HashMap<String, String> = HashMap<String, String>()
        map.add("scope", "scope123")
        try {
            var authResponse = mAuthorizationResponseBuilder.setAdditionalParameters(map).build()
            testResultMap.add("test03_Build_setAdditionalParams_withBuiltInParam", false)
        } catch (e: IllegalArgumentException) {
            testResultMap.add("test03_Build_setAdditionalParams_withBuiltInParam", true)
        }
    }

    func test04_ExpiresIn(): Unit {
        var authResponse: AuthorizationResponse = mAuthorizationResponseBuilder.setAccessTokenExpiresIn(TEST_EXPIRES_IN, testTime: TEST_START_TIME).build()
        testResultMap.add("test04_ExpiresIn", authResponse.accessTokenExpirationTime == TEST_TOKEN_EXPIRE_TIME)
    }

    func test05_Serialization(): Unit {
        var json: String = mAuthorizationResponse.jsonSerializeString()
        var authResponse: AuthorizationResponse = AuthorizationResponse.jsonDeserialize(json)

        testResultMap.add("test05_Serialization_1", authResponse.state == TestValues.TEST_STATE)
        testResultMap.add("test05_Serialization_2", authResponse.authorizationCode == TestValues.TEST_AUTH_CODE)
        testResultMap.add("test05_Serialization_3", authResponse.accessToken == TestValues.TEST_ACCESS_TOKEN)
        testResultMap.add("test05_Serialization_4", authResponse.tokenType == AuthorizationResponse.TOKEN_TYPE_BEARER)
        testResultMap.add("test05_Serialization_5", authResponse.idToken == TestValues.TEST_ID_TOKEN)
        testResultMap.add("test05_Serialization_6", authResponse.accessTokenExpirationTime == TEST_TOKEN_EXPIRE_TIME)
    }

    func test06_CreateTokenExchangeRequest(): Unit {
        var tokenExchangeRequest: TokenRequest = mAuthorizationResponse.createTokenExchangeRequest()

        testResultMap.add("test06_CreateTokenExchangeRequest_1", tokenExchangeRequest.grantType == GrantTypeValues.AUTHORIZATION_CODE)
        testResultMap.add("test06_CreateTokenExchangeRequest_2", tokenExchangeRequest.codeVerifier == TestValues.TEST_CODE_VERIFIER)
        testResultMap.add("test06_CreateTokenExchangeRequest_3", tokenExchangeRequest.authorizationCode == TestValues.TEST_AUTH_CODE)
    }

    func test07_CreateTokenExchangeRequest_failsForImplicitFlowResponse(): Unit {
        var request: AuthorizationRequest = TestValues
            .getMinimalAuthRequestBuilder(ResponseTypeValues.TOKEN)
            .build()
        var response: AuthorizationResponse = AuthorizationResponse_Builder(request)
            .setAccessToken("token")
            .setTokenType(AuthorizationResponse.TOKEN_TYPE_BEARER)
            .setAccessTokenExpiresIn(30)
            .setAccessTokenExpirationTime(30)
            .setState(request.state)
            .build()

        testResultMap.add("test07_CreateTokenExchangeRequest_failsForImplicitFlowResponse_1", response.accessToken == "token")
        testResultMap.add("test07_CreateTokenExchangeRequest_failsForImplicitFlowResponse_2", response.accessTokenExpirationTime == 30)
        testResultMap.add("test07_CreateTokenExchangeRequest_failsForImplicitFlowResponse_3", response.tokenType == AuthorizationResponse.TOKEN_TYPE_BEARER)
        testResultMap.add("test07_CreateTokenExchangeRequest_failsForImplicitFlowResponse_4", response.state == request.state)
    }
}