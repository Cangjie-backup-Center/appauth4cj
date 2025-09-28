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
public class AuthorizationRequestTest01 {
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

                    Button("testBuilder_nullConfiguration")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testBuilder_nullConfiguration")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                AuthorizationRequest_Builder(TestValues.getTestServiceConfig(),
                                    TestValues.TEST_CLIENT_ID, ResponseTypeValues.CODE, TestValues.TEST_APP_REDIRECT_URI)
                                resultMessage = "方法:testBuilder_nullConfiguration =====> true"
                        }

                    Button("testBuilder_emptyClientId")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testBuilder_emptyClientId")
                        .onClick {
                            => try {
                                AuthorizationRequestTestInit()
                                AuthorizationRequest_Builder(TestValues.getTestServiceConfig(), "",
                                    ResponseTypeValues.CODE, TestValues.TEST_APP_REDIRECT_URI)
                                resultMessage = "方法:testBuilder_emptyClientId =====> false"
                            } catch (e: NoneValueException) {
                                resultMessage = "方法:testBuilder_emptyClientId =====> true"
                            }
                        }

                    Button("testBuilder_emptyResponseType")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testBuilder_emptyResponseType")
                        .onClick {
                            => try {
                                AuthorizationRequestTestInit()
                                AuthorizationRequest_Builder(TestValues.getTestServiceConfig(),
                                    TestValues.TEST_CLIENT_ID, "", TestValues.TEST_APP_REDIRECT_URI)
                                resultMessage = "方法:testBuilder_emptyResponseType =====> false"
                            } catch (e: NoneValueException) {
                                resultMessage = "方法:testBuilder_emptyResponseType =====> true"
                            }
                        }

                    Button("testBuilder_nullRedirectUri")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testBuilder_nullRedirectUri")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                AuthorizationRequest_Builder(TestValues.getTestServiceConfig(),
                                    TestValues.TEST_CLIENT_ID, ResponseTypeValues.CODE, Uri_Builder().build())
                                resultMessage = "方法:testBuilder_nullRedirectUri =====> true"
                        }

                    Button("testClientId_fromConstructor")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testClientId_fromConstructor")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder.build()
                                if (request.clientId == TestValues.TEST_CLIENT_ID) {
                                    resultMessage = "方法:testClientId_fromConstructor =====> true"
                                } else {
                                    resultMessage = "方法:testClientId_fromConstructor =====> false"
                                }
                        }

                    Button("testClientId_empty")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testClientId_empty")
                        .onClick {
                            => try {
                                AuthorizationRequestTestInit()
                                mRequestBuilder
                                    .setClientId("")
                                    .build()
                                resultMessage = "方法:testClientId_empty =====> false"
                            } catch (e: NoneValueException) {
                                resultMessage = "方法:testClientId_empty =====> true"
                            }
                        }

                    Button("testCodeVerifier_autoGenerated")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testCodeVerifier_autoGenerated")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder.build()
                                if (request.codeVerifier.isEmpty()) {
                                    resultMessage = "方法:testCodeVerifier_autoGenerated 1 =====> false"
                                    return
                                }
                                if (request.codeVerifierChallenge.isEmpty()) {
                                    resultMessage = "方法:testCodeVerifier_autoGenerated 2 =====> false"
                                    return
                                }
                                if (request.codeVerifierChallengeMethod.isEmpty()) {
                                    resultMessage = "方法:testCodeVerifier_autoGenerated 3 =====> false"
                                    return
                                }

                                resultMessage = "方法:testCodeVerifier_autoGenerated =====> true"
                        }

                    Button("testCodeVerifier_tooShort")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testCodeVerifier_tooShort")
                        .onClick {
                            => try {
                                AuthorizationRequestTestInit()
                                mRequestBuilder
                                    .setCodeVerifier(generateString(CodeVerifierUtil.MIN_CODE_VERIFIER_LENGTH - 1))
                                    .build()
                                resultMessage = "方法:testCodeVerifier_tooShort =====> false"
                            } catch (e: IllegalArgumentException) {
                                resultMessage = "方法:testCodeVerifier_tooShort =====> true"
                            }
                        }

                    Button("testCodeVerifier_tooLong")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testCodeVerifier_tooLong")
                        .onClick {
                            =>
                                try {
                                    AuthorizationRequestTestInit()
                                    mRequestBuilder
                                        .setCodeVerifier(generateString(CodeVerifierUtil.MAX_CODE_VERIFIER_LENGTH + 1))
                                        .build()
                                    resultMessage = "方法:testCodeVerifier_tooLong =====> false"
                                } catch (e: IllegalArgumentException) {
                                    resultMessage = "方法:testCodeVerifier_tooLong =====> true"
                                }
                        }

                    Button("testCodeVerifier_illegalChars")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testCodeVerifier_illegalChars")
                        .onClick {
                            =>
                                try {
                                    AuthorizationRequestTestInit()
                                    mRequestBuilder
                                        .setCodeVerifier("##ILLEGAL!$!")
                                        .build()
                                    resultMessage = "方法:testCodeVerifier_illegalChars =====> false"
                                } catch (e: IllegalArgumentException) {
                                    resultMessage = "方法:testCodeVerifier_illegalChars =====> true"
                                }
                        }

                    Button("testCodeVerifier_disabled")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testCodeVerifier_disabled")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder
                                    .setCodeVerifier("")
                                    .build()

                                if (!request.codeVerifier.isEmpty()) {
                                    resultMessage = "方法:testCodeVerifier_disabled 1 =====> false"
                                    return
                                }
                                if (!request.codeVerifierChallenge.isEmpty()) {
                                    resultMessage = "方法:testCodeVerifier_disabled 2 =====> false"
                                    return
                                }
                                if (!request.codeVerifierChallengeMethod.isEmpty()) {
                                    resultMessage = "方法:testCodeVerifier_disabled 3 =====> false"
                                    return
                                }

                                resultMessage = "方法:testCodeVerifier_disabled =====> true"
                        }

                    Button("testCodeVerifier_customized")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testCodeVerifier_customized")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder
                                    .setCodeVerifier(TEST_CODE_VERIFIER, "myChallenge", "myChallengeMethod")
                                    .build()
                                if (!request.codeVerifier.startsWith(TEST_CODE_VERIFIER)) {
                                    resultMessage = "方法:testCodeVerifier_customized 1 =====> false"
                                    return
                                }
                                if (!request.codeVerifierChallenge.startsWith("myChallenge")) {
                                    resultMessage = "方法:testCodeVerifier_customized 2 =====> false"
                                    return
                                }
                                if (!request.codeVerifierChallengeMethod.startsWith("myChallengeMethod")) {
                                    resultMessage = "方法:testCodeVerifier_customized 3 =====> false"
                                    return
                                }

                                resultMessage = "方法:testCodeVerifier_customized =====> true"
                        }

                    Button("testCodeVerifier_withoutCodeChallenge")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testCodeVerifier_withoutCodeChallenge")
                        .onClick {
                            =>
                                try {
                                    AuthorizationRequestTestInit()
                                    mRequestBuilder
                                        .setCodeVerifier(TEST_CODE_VERIFIER, "", CodeVerifierUtil.getCodeVerifierChallengeMethod())
                                        .build()
                                    resultMessage = "方法:testCodeVerifier_withoutCodeChallenge =====> false"
                                } catch (e: NoneValueException) {
                                    resultMessage = "方法:testCodeVerifier_withoutCodeChallenge =====> true"
                                }
                        }

                    Button("testCodeVerifier_withoutCodeChallengeMethod")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testCodeVerifier_withoutCodeChallengeMethod")
                        .onClick {
                            =>
                                try {
                                    AuthorizationRequestTestInit()
                                    mRequestBuilder.setCodeVerifier(TEST_CODE_VERIFIER,
                                        CodeVerifierUtil.deriveCodeVerifierChallenge(TEST_CODE_VERIFIER), "").build()
                                    resultMessage = "方法:testCodeVerifier_withoutCodeChallengeMethod =====> false"
                                } catch (e: NoneValueException) {
                                    resultMessage = "方法:testCodeVerifier_withoutCodeChallengeMethod =====> true"
                                }
                        }

                    Button("testDisplay_unspecified")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testDisplay_unspecified")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder.build()
                                if (request.display.isEmpty()) {
                                	resultMessage = "方法:testCodeVerifier_withoutCodeChallengeMethod =====> true"
                                } else {
                                	resultMessage = "方法:testCodeVerifier_withoutCodeChallengeMethod =====> false"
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
