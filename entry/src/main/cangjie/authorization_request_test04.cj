/**
 * Created on 2025/9/18
 */

package ohos_app_cangjie_entry

import std.unittest.testmacro.*
import std.collection.HashMap
import std.unittest.*
import appauth.AuthorizationRequest
import appauth.AuthorizationRequest_Builder
import appauth.ResponseTypeValues
import appauth.AuthorizationServiceConfiguration
import std.collection.ArrayList
import appauth.CodeVerifierUtil
import appauth.AuthorizationRequest_Display
import appauth.AuthorizationRequest_Prompt
import stdx.encoding.json.*
import appauth.AuthorizationRequest_Scope
import appauth.AuthorizationRequest_ResponseMode
import appauth.Uri_Builder
import ohos.state_macro_manage.*
import ohos.component.*
import std.collection.HashSet
import ohos.hilog.Hilog

@Entry
@Component
public class AuthorizationRequestTest04 {
    private let TEST_CODE_VERIFIER: String = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_~."
    private var TEST_ADDITIONAL_PARAMS: HashMap<String, String> = HashMap<String, String>()
    private let TEST_CLAIMS: String = "{\n"
        + " \"userinfo\":{\"email\":{\"essential\":true}},\n"
        + " \"id_token\":{\"gender\":null}\n"
        + "}"

    private var mRequestBuilder: AuthorizationRequest_Builder = AuthorizationRequest_Builder(
        TestValues.getTestServiceConfig(), TestValues.TEST_CLIENT_ID, ResponseTypeValues.CODE,
        TestValues.TEST_APP_REDIRECT_URI)

    func AuthorizationRequestTestInit() {
        mRequestBuilder = AuthorizationRequest_Builder(TestValues.getTestServiceConfig(), TestValues.TEST_CLIENT_ID,
            ResponseTypeValues.CODE, TestValues.TEST_APP_REDIRECT_URI)
    }

    @State @Watch[messageLog] // 结果显示，true为正确-符合预期，false为错误-不符合预期
    var resultMessage: String = ""

    func messageLog(): Unit {
    	Hilog.error(222, "AuthorizationResponseTest", resultMessage)
    }

    protected override func aboutToAppear() {
        mRequestBuilder = AuthorizationRequest_Builder(TestValues.getTestServiceConfig(), TestValues.TEST_CLIENT_ID,
            ResponseTypeValues.CODE, TestValues.TEST_APP_REDIRECT_URI)
    }

    func build() {
        Column {
            Scroll() {
                Column() {
                    Button("testClaimsLocales_empty")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testClaimsLocales_empty")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                try {
                                	var req: AuthorizationRequest = mRequestBuilder
                                    .setUiLocales("")
                                    .build()
                                    resultMessage = "方法:testClaimsLocales_empty =====> false"
                                } catch (e: NoneValueException) {
                                	resultMessage = "方法:testClaimsLocales_empty =====> true"
                                }
                        }

                    Button("testBuilder_setAdditionalParams_withBuiltInParam")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testBuilder_setAdditionalParams_withBuiltInParam")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var additionalParams: HashMap<String, String> = HashMap<String, String>()
                                additionalParams.add("scope", AuthorizationRequest_Scope.EMAIL)
                                try {
                                    // 扩展方法设置的是自定义参数，scope不是自定义参数
                                	var request = mRequestBuilder.setAdditionalParameters(additionalParams).build()
                                    resultMessage = "方法:testBuilder_setAdditionalParams_withBuiltInParam =====> false"
                                } catch (e: IllegalArgumentException) {
                                	resultMessage = "方法:testBuilder_setAdditionalParams_withBuiltInParam =====> true"
                                }
                        }

                    Button("testToUri")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testToUri")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder.build()
                                var uri = request.toUri()

                                var srcNames = HashSet<String>([
                                    AuthorizationRequest.PARAM_CLIENT_ID,
                                    AuthorizationRequest.PARAM_RESPONSE_TYPE,
                                    AuthorizationRequest.PARAM_REDIRECT_URI,
                                    AuthorizationRequest.PARAM_STATE,
                                    AuthorizationRequest.PARAM_NONCE,
                                    AuthorizationRequest.PARAM_CODE_CHALLENGE,
                                    AuthorizationRequest.PARAM_CODE_CHALLENGE_METHOD
                                ])
                                var queryNames = uri.getQueryParameterNames()
                                if (queryNames.size == 7) {
                                    if (uri.getQueryParameter(AuthorizationRequest.PARAM_CLIENT_ID) == TestValues.TEST_CLIENT_ID &&
                                        uri.getQueryParameter(AuthorizationRequest.PARAM_RESPONSE_TYPE) == ResponseTypeValues.CODE &&
                                        uri.getQueryParameter(AuthorizationRequest.PARAM_REDIRECT_URI) == TestValues.TEST_APP_REDIRECT_URI.toString() &&
                                        uri.getQueryParameter(AuthorizationRequest.PARAM_STATE) == request.state &&
                                        uri.getQueryParameter(AuthorizationRequest.PARAM_NONCE) == request.nonce &&
                                        uri.getQueryParameter(AuthorizationRequest.PARAM_CODE_CHALLENGE) == request.codeVerifierChallenge &&
                                        uri.getQueryParameter(AuthorizationRequest.PARAM_CODE_CHALLENGE_METHOD) == request.codeVerifierChallengeMethod
                                    ) {
                                    	resultMessage = "方法:testToUri =====> true"
                                        return
                                    }
                                }
                                resultMessage = "方法:testToUri =====> false"
                        }

                    Button("testJsonSerialize_clientId")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testJsonSerialize_clientId")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var copy: AuthorizationRequest = serializeDeserialize(
                                    mRequestBuilder
                                        .setClientId(TestValues.TEST_CLIENT_ID)
                                        .build())
                                if (copy.clientId == TestValues.TEST_CLIENT_ID) {
                                	resultMessage = "方法:testJsonSerialize_clientId =====> true"
                                } else {
                                	resultMessage = "方法:testJsonSerialize_clientId =====> false"
                                }
                        }

                    Button("testJsonSerialize_display")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testJsonSerialize_display")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var copy: AuthorizationRequest = serializeDeserialize(
                                    mRequestBuilder
                                        .setDisplay(AuthorizationRequest_Display.POPUP)
                                        .build())
                                if (copy.display == AuthorizationRequest_Display.POPUP) {
                                	resultMessage = "方法:testJsonSerialize_display =====> true"
                                } else {
                                	resultMessage = "方法:testJsonSerialize_display =====> false"
                                }
                        }

                    Button("testJsonSerialize_loginHint")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testJsonSerialize_loginHint")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var copy: AuthorizationRequest = serializeDeserialize(
                                    mRequestBuilder.setLoginHint(TestValues.TEST_EMAIL_ADDRESS).build())
                                if (copy.loginHint == TestValues.TEST_EMAIL_ADDRESS) {
                                	resultMessage = "方法:testJsonSerialize_loginHint =====> true"
                                } else {
                                	resultMessage = "方法:testJsonSerialize_loginHint =====> false"
                                }
                        }

                    Button("testJsonSerialize_prompt")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testJsonSerialize_prompt")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var copy: AuthorizationRequest = serializeDeserialize(
                                    mRequestBuilder.setPrompt(AuthorizationRequest_Prompt.CONSENT).build())
                                if (copy.prompt == AuthorizationRequest_Prompt.CONSENT) {
                                	resultMessage = "方法:testJsonSerialize_prompt =====> true"
                                } else {
                                	resultMessage = "方法:testJsonSerialize_prompt =====> false"
                                }
                        }

                    Button("testJsonSerialize_uiLocales")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testJsonSerialize_uiLocales")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var copy: AuthorizationRequest = serializeDeserialize(
                                    mRequestBuilder
                                        .setUiLocales("en de fr-CA")
                                        .build())
                                if (copy.uiLocales == "en de fr-CA") {
                                	resultMessage = "方法:testJsonSerialize_uiLocales =====> true"
                                } else {
                                	resultMessage = "方法:testJsonSerialize_uiLocales =====> false"
                                }
                        }

                    Button("testJsonSerialize_redirectUri")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testJsonSerialize_redirectUri")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var copy: AuthorizationRequest = serializeDeserialize(
                                    mRequestBuilder
                                        .setRedirectUri(TestValues.TEST_APP_REDIRECT_URI)
                                        .build())
                                if (copy.redirectUri.toString() == TestValues.TEST_APP_REDIRECT_URI.toString()) {
                                	resultMessage = "方法:testJsonSerialize_redirectUri =====> true"
                                } else {
                                	resultMessage = "方法:testJsonSerialize_redirectUri =====> false"
                                }
                        }

                    Button("testJsonSerialize_responseMode")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testJsonSerialize_responseMode")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var copy: AuthorizationRequest = serializeDeserialize(
                                    mRequestBuilder
                                        .setResponseMode(AuthorizationRequest_ResponseMode.QUERY)
                                        .build())
                                if (copy.responseMode == AuthorizationRequest_ResponseMode.QUERY) {
                                	resultMessage = "方法:testJsonSerialize_responseMode =====> true"
                                } else {
                                	resultMessage = "方法:testJsonSerialize_responseMode =====> false"
                                }
                        }

                    Button("testJsonSerialize_responseType")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testJsonSerialize_responseType")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var copy: AuthorizationRequest = serializeDeserialize(
                                    mRequestBuilder
                                        .setResponseType(ResponseTypeValues.CODE)
                                        .build())
                                if (copy.responseType == ResponseTypeValues.CODE) {
                                	resultMessage = "方法:testJsonSerialize_responseType =====> true"
                                } else {
                                	resultMessage = "方法:testJsonSerialize_responseType =====> false"
                                }
                        }

                    Button("testJsonSerialize_scope")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testJsonSerialize_scope")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var copy: AuthorizationRequest = serializeDeserialize(
                                    mRequestBuilder
                                        .setScope(AuthorizationRequest_Scope.EMAIL)
                                        .build())
                                if (copy.scope == AuthorizationRequest_Scope.EMAIL) {
                                	resultMessage = "方法:testJsonSerialize_scope =====> true"
                                } else {
                                	resultMessage = "方法:testJsonSerialize_scope =====> false"
                                }
                        }

                    Button("testJsonSerialize_state")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testJsonSerialize_state")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var copy: AuthorizationRequest = serializeDeserialize(
                                    mRequestBuilder
                                        .setState(TestValues.TEST_STATE)
                                        .build())
                                if (copy.state == TestValues.TEST_STATE) {
                                	resultMessage = "方法:testJsonSerialize_state =====> true"
                                } else {
                                	resultMessage = "方法:testJsonSerialize_state =====> false"
                                }
                        }

                    Button("testJsonSerialize_nonce")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testJsonSerialize_nonce")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var copy: AuthorizationRequest = serializeDeserialize(
                                    mRequestBuilder
                                        .setNonce(TestValues.TEST_NONCE)
                                        .build())
                                if (copy.nonce == TestValues.TEST_NONCE) {
                                	resultMessage = "方法:testJsonSerialize_nonce =====> true"
                                } else {
                                	resultMessage = "方法:testJsonSerialize_nonce =====> false"
                                }
                        }

                    Button("testJsonSerialize_claims")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testJsonSerialize_claims")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var claims: JsonObject = JsonValue.fromStr(TEST_CLAIMS).asObject()  // JsonString(TEST_CLAIMS).asObject()
                                var copy: AuthorizationRequest = serializeDeserialize(
                                    mRequestBuilder
                                        .setClaims(claims)
                                        .build())
                                if (copy.claims.toString() == claims.toJsonString()) {
                                	resultMessage = "方法:testJsonSerialize_claims =====> true"
                                } else {
                                	resultMessage = "方法:testJsonSerialize_claims =====> false"
                                }
                        }

                }
            }
        }
    }

    private func serializeDeserialize(request: AuthorizationRequest): AuthorizationRequest {
        return AuthorizationRequest.jsonDeserialize(request.jsonSerializeString())
    }

    private func generateString(length: Int64): String {
        var builder: StringBuilder = StringBuilder()
        for (i in 0..length) {
            builder.append('0')
        }
        return builder.toString()
    }
}
