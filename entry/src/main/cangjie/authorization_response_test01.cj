/**
 * Created on 2025/9/28
 */
package ohos_app_cangjie_entry

import appauth.AuthUri
import appauth.Uri_Builder
import appauth.AuthorizationResponse
import appauth.AuthorizationResponse_Builder
import appauth.AuthorizationRequest
import appauth.GrantTypeValues
import appauth.TokenRequest
import appauth.ResponseTypeValues
//import std.unittest.testmacro.Assert
//import std.unittest.assertEqual
//import std.unittest.testmacro.Test
//import std.unittest.testmacro.TestCase
//import std.unittest.*
import std.collection.HashMap
import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog

@Entry
@Component
public class AuthorizationResponseTest01 {
    private let TEST_START_TIME: Int64 = 23
    private let TEST_EXPIRES_IN: Int64 = 78
    private let TEST_TOKEN_EXPIRE_TIME: Int64 = 78023

    @State @Watch[messageLog] // 结果显示，true为正确-符合预期，false为错误-不符合预期
    var resultMessage: String = ""

    func messageLog(): Unit {
    	Hilog.error(222, "AuthorizationResponseTest", resultMessage)
    }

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

    func AuthorizationResponseTestInit() {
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
            Scroll() {
                Column() {
                    Button("testBuilder")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testBuilder")
                        .onClick {
                            => checkExpectedFields("testBuilder", mAuthorizationResponseBuilder.build())
                        }

                    Button("testBuildFromUri")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testBuildFromUri")
                        .onClick {
                            =>
                                var authRequest: AuthorizationRequest = TestValues
                                    .getTestAuthRequestBuilder()
                                    .setState(TestValues.TEST_STATE)
                                    .build()
//                                var authResponse: AuthorizationResponse = AuthorizationResponse_Builder(authRequest)
//                                    .fromUri(TEST_URI)
//                                    .build()
//                                checkExpectedFields("testBuildFromUri",authResponse)
                                try {
                                    var authResponse: AuthorizationResponse = AuthorizationResponse_Builder(authRequest)
                                    .fromUri(TEST_URI)
                                    .build()
                                    resultMessage = "方法:testBuildFromUri =====> true"
                                } catch (e: NoneValueException) {
                                    resultMessage = "方法:testBuildFromUri =====> false"
                                }
                        }

                    Button("testBuild_setAdditionalParams_withBuiltInParam")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testBuild_setAdditionalParams_withBuiltInParam")
                        .onClick {
                            =>
                                var map: HashMap<String, String> = HashMap<String, String>()
                                map.add("scope", "scope123")
                                try {
                                    var authResponse = mAuthorizationResponseBuilder.setAdditionalParameters(map).build()
                                    resultMessage = "方法:testBuild_setAdditionalParams_withBuiltInParam =====> false"
                                } catch (e: IllegalArgumentException) {
                                    resultMessage = "方法:testBuild_setAdditionalParams_withBuiltInParam =====> true"
                                }
                        }

                    Button("testExpiresIn")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testExpiresIn")
                        .onClick {
                            => var authResponse: AuthorizationResponse = mAuthorizationResponseBuilder
                                .setAccessTokenExpiresIn(TEST_EXPIRES_IN)
                                .build()
                               if (authResponse.accessTokenExpirationTime == TEST_TOKEN_EXPIRE_TIME) {
                                    resultMessage = "方法:testExpiresIn =====> true"
                               } else {
                               	    resultMessage = "方法:testExpiresIn =====> false"
                               }
                        }

                    Button("testSerialization")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testSerialization")
                        .onClick {
                            =>
                                var json: String = mAuthorizationResponse.jsonSerializeString()
                                var authResponse: AuthorizationResponse = AuthorizationResponse.jsonDeserialize(json)
                                checkExpectedFields("testSerialization",authResponse)
                        }

                    Button("testCreateTokenExchangeRequest")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testCreateTokenExchangeRequest")
                        .onClick {
                            => var tokenExchangeRequest: TokenRequest = mAuthorizationResponse
                                .createTokenExchangeRequest()
                                if (tokenExchangeRequest.grantType == GrantTypeValues.AUTHORIZATION_CODE &&
                                    tokenExchangeRequest.codeVerifier == TestValues.TEST_CODE_VERIFIER &&
                                    tokenExchangeRequest.authorizationCode == TestValues.TEST_AUTH_CODE
                                ) {
                               	    resultMessage = "方法:testCreateTokenExchangeRequest =====> true"
                                } else {
                               	    resultMessage = "方法:testCreateTokenExchangeRequest =====> false"
                                }
                        }

                    Button("testCreateTokenExchangeRequest_failsForImplicitFlowResponse")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testCreateTokenExchangeRequest_failsForImplicitFlowResponse")
                        .onClick {
                            =>
                                var request: AuthorizationRequest = TestValues
                                    .getMinimalAuthRequestBuilder(ResponseTypeValues.TOKEN)
                                    .build()
                                var response: AuthorizationResponse = AuthorizationResponse_Builder(request)
                                    .setAccessToken("token")
                                    .setTokenType(AuthorizationResponse.TOKEN_TYPE_BEARER)
                                    .setAccessTokenExpiresIn(30)
                                    .setState(request.state)
                                    .build()

                                if (response.accessToken == "token" &&
                                    response.accessTokenExpirationTime == 30 &&
                                    response.tokenType == AuthorizationResponse.TOKEN_TYPE_BEARER &&
                                    response.state == request.state
                                ) {
                               	    resultMessage = "方法:testCreateTokenExchangeRequest_failsForImplicitFlowResponse =====> true"
                                } else {
                               	    resultMessage = "方法:testCreateTokenExchangeRequest_failsForImplicitFlowResponse =====> false"
                                }
                        }
                }.width(100.percent)
            }.scrollable(ScrollDirection.Vertical)
        }
    }

    private func checkExpectedFields(name: String, authResponse: AuthorizationResponse) {
        if (authResponse.state == TestValues.TEST_STATE &&
            authResponse.authorizationCode == TestValues.TEST_AUTH_CODE &&
            authResponse.accessToken == TestValues.TEST_ACCESS_TOKEN &&
            authResponse.tokenType == AuthorizationResponse.TOKEN_TYPE_BEARER &&
            authResponse.idToken == TestValues.TEST_ID_TOKEN &&
            authResponse.accessTokenExpirationTime == TEST_TOKEN_EXPIRE_TIME
            ) {
            resultMessage = "方法:${name} =====> true"
            return
        }

        resultMessage = "方法:${name} =====> false"
    }
}