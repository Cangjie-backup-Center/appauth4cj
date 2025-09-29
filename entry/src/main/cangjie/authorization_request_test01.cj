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
                Row(2) {
                    Column() {
                        Button("testBuilder_nullConfiguration")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testBuilder_nullConfiguration")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    AuthorizationRequest_Builder(TestValues.getTestServiceConfig(),
                                        TestValues.TEST_CLIENT_ID, ResponseTypeValues.CODE, TestValues.TEST_APP_REDIRECT_URI)
                                    resultMessage = "方法:testBuilder_nullConfiguration =====> true"
                            }
    
                        Button("testBuilder_emptyClientId")
                            .fontSize(10).width(100.percent).margin(2)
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
                            .fontSize(10).width(100.percent).margin(2)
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
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testBuilder_nullRedirectUri")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    AuthorizationRequest_Builder(TestValues.getTestServiceConfig(),
                                        TestValues.TEST_CLIENT_ID, ResponseTypeValues.CODE, Uri_Builder().build())
                                    resultMessage = "方法:testBuilder_nullRedirectUri =====> true"
                            }
    
                        Button("testClientId_fromConstructor")
                            .fontSize(10).width(100.percent).margin(2)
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
                            .fontSize(10).width(100.percent).margin(2)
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
                            .fontSize(10).width(100.percent).margin(2)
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
                            .fontSize(10).width(100.percent).margin(2)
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
                            .fontSize(10).width(100.percent).margin(2)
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
                            .fontSize(10).width(100.percent).margin(2)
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
                            .fontSize(10).width(100.percent).margin(2)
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
                            .fontSize(10).width(100.percent).margin(2)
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
                            .fontSize(10).width(100.percent).margin(2)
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
                            .fontSize(10).width(100.percent).margin(2)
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
                            .fontSize(10).width(100.percent).margin(2)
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
                            
                        Button("testJsonSerialize_claimsLocales")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testJsonSerialize_claimsLocales")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    var arr = ArrayList<String>()
                                    arr.add("en")
                                    arr.add("de")
                                    arr.add("fr-CA")
                                    var copy: AuthorizationRequest = serializeDeserialize(
                                        mRequestBuilder
                                            .setClaimsLocales(arr.toArray())
                                            .build())
                                    if (copy.claimsLocales == "en de fr-CA") {
                                        resultMessage = "方法:testJsonSerialize_claimsLocales =====> true"
                                    } else {
                                        resultMessage = "方法:testJsonSerialize_claimsLocales =====> false"
                                    }
                            }
                    }.width(50.percent).height(100.percent)

                    Column() {
                        Button("testDisplay")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testDisplay")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    var req: AuthorizationRequest = mRequestBuilder
                                        .setDisplay(AuthorizationRequest_Display.TOUCH)
                                        .build()
                                    if (req.display == AuthorizationRequest_Display.TOUCH) {
                                        resultMessage = "方法:testDisplay =====> true"
                                    } else {
                                        resultMessage = "方法:testDisplay =====> false"
                                    }
                            }

                        Button("testDisplay_withEmptyValue")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testDisplay_withEmptyValue")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    try {
                                        var req: AuthorizationRequest = mRequestBuilder
                                            .setDisplay("")
                                            .build()
                                        resultMessage = "方法:testDisplay_withEmptyValue =====> false"
                                    } catch (e: NoneValueException) {
                                        resultMessage = "方法:testDisplay_withEmptyValue =====> true"
                                    }
                            }

                        Button("testLoginHint_unspecified")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testLoginHint_unspecified")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    var request: AuthorizationRequest = mRequestBuilder.build()
                                    if (request.loginHint.isEmpty()) {
                                        resultMessage = "方法:testLoginHint_unspecified =====> true"
                                    } else {
                                        resultMessage = "方法:testLoginHint_unspecified =====> false"
                                    }
                            }

                        Button("testLoginHint")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testLoginHint")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    var req: AuthorizationRequest = mRequestBuilder
                                        .setLoginHint(TestValues.TEST_EMAIL_ADDRESS)
                                        .build()
                                        if (req.loginHint == TestValues.TEST_EMAIL_ADDRESS) {
                                        resultMessage = "方法:testLoginHint =====> true"
                                    } else {
                                        resultMessage = "方法:testLoginHint =====> false"
                                    }
                            }

                        Button("testLoginHint_withEmptyValue")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testLoginHint_withEmptyValue")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    try {
                                        var req: AuthorizationRequest = mRequestBuilder
                                            .setLoginHint("")
                                            .build()
                                        resultMessage = "方法:testLoginHint_withEmptyValue =====> false"
                                    } catch (e: NoneValueException) {
                                        resultMessage = "方法:testLoginHint_withEmptyValue =====> true"
                                    }
                            }

                        Button("testPrompt_unspecified")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testPrompt_unspecified")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    var request: AuthorizationRequest = mRequestBuilder.build()
                                    if (request.prompt.isEmpty() && request.getPromptValues().size == 0) {
                                        resultMessage = "方法:testPrompt_unspecified =====> true"
                                    } else {
                                        resultMessage = "方法:testPrompt_unspecified =====> false"
                                    }
                            }

                        Button("testPrompt")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testPrompt")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    var req: AuthorizationRequest = mRequestBuilder
                                        .setPrompt(AuthorizationRequest_Prompt.LOGIN)
                                        .build()
                                    if (req.prompt == AuthorizationRequest_Prompt.LOGIN &&
                                        req.getPromptValues().contains(AuthorizationRequest_Prompt.LOGIN)) {
                                        resultMessage = "方法:testPrompt =====> true"
                                    } else {
                                        resultMessage = "方法:testPrompt =====> false"
                                    }
                            }

                        Button("testPrompt_empty")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testPrompt_empty")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    try {
                                        var request = mRequestBuilder
                                        .setPrompt("")
                                        .build()
                                        resultMessage = "方法:testPrompt_empty =====> false"
                                    } catch (e: NoneValueException) {
                                        resultMessage = "方法:testPrompt_empty =====> true"
                                    }
                            }

                        Button("testPrompt_withVarargs")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testPrompt_withVarargs")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    var req: AuthorizationRequest = mRequestBuilder
                                        .setPromptValues(AuthorizationRequest_Prompt.LOGIN,
                                            AuthorizationRequest_Prompt.CONSENT)
                                        .build()
                                    if (req.getPromptValues().contains(AuthorizationRequest_Prompt.LOGIN) &&
                                        req.getPromptValues().contains(AuthorizationRequest_Prompt.CONSENT)) {
                                        resultMessage = "方法:testPrompt_withVarargs =====> true"
                                    } else {
                                        resultMessage = "方法:testPrompt_withVarargs =====> false"
                                    }
                            }

                        Button("testPrompt_withNullVarargsArray")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testPrompt_withNullVarargsArray")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    var request: AuthorizationRequest = mRequestBuilder
                                        .setPromptValues(Array<String>())
                                        .build()
                                    if (request.prompt.isEmpty() && request.getPromptValues().isEmpty()) {
                                        resultMessage = "方法:testPrompt_withNullVarargsArray =====> true"
                                    } else {
                                        resultMessage = "方法:testPrompt_withNullVarargsArray =====> false"
                                    }
                            }

                        Button("testPrompt_withEmptyStringInVarargs")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testPrompt_withEmptyStringInVarargs")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    try {
                                        var request = mRequestBuilder
                                        .setPromptValues("")
                                        .build()
                                        resultMessage = "方法:testPrompt_withEmptyStringInVarargs =====> false"
                                    } catch (e: NoneValueException) {
                                        resultMessage = "方法:testPrompt_withEmptyStringInVarargs =====> true"
                                    }
                            }

                        Button("testPrompt_withIterable")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testPrompt_withIterable")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    var arr = ArrayList<String>()
                                    arr.add(AuthorizationRequest_Prompt.SELECT_ACCOUNT)
                                    arr.add(AuthorizationRequest_Prompt.CONSENT)
                                    var req: AuthorizationRequest = mRequestBuilder
                                        .setPromptValues(arr.toArray())
                                        .build()
                                    if (req.getPromptValues().size == arr.size) {
                                        if (req.getPromptValues().contains(all: arr)) {
                                            resultMessage = "方法:testPrompt_withIterable =====> true"
                                        } else {
                                            resultMessage = "方法:testPrompt_withIterable =====> false"
                                        }
                                    } else {
                                        resultMessage = "方法:testPrompt_withIterable =====> false"
                                    }
                            }

                        Button("testPrompt_withIterableContainingEmptyValue")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testPrompt_withIterableContainingEmptyValue")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    var arr = ArrayList<String>()
                                    arr.add(AuthorizationRequest_Prompt.SELECT_ACCOUNT)
                                    arr.add("")
                                    try {
                                        var request = mRequestBuilder
                                        .setPromptValues(arr.toArray())
                                        .build()
                                        resultMessage = "方法:testPrompt_withIterableContainingEmptyValue =====> false"
                                    } catch (e: NoneValueException) {
                                        resultMessage = "方法:testPrompt_withIterableContainingEmptyValue =====> true"
                                    }
                            }

                        Button("testUiLocales_unspecified")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testUiLocales_unspecified")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    var request: AuthorizationRequest = mRequestBuilder.build()
                                    if (request.uiLocales.isEmpty() && request.getUiLocales().isEmpty()) {
                                        resultMessage = "方法:testUiLocales_unspecified =====> true"
                                    } else {
                                        resultMessage = "方法:testUiLocales_unspecified =====> false"
                                    }
                            }

                        Button("testUiLocales")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testUiLocales")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    var req: AuthorizationRequest = mRequestBuilder
                                        .setUiLocales("en de fr-CA")
                                        .build()
                                    if (req.uiLocales == "en de fr-CA" &&
                                        req.getUiLocales().contains("en") &&
                                        req.getUiLocales().contains("de") &&
                                        req.getUiLocales().contains("fr-CA")) {
                                        resultMessage = "方法:testUiLocales =====> true"
                                    } else {
                                        resultMessage = "方法:testUiLocales =====> false"
                                    }
                            }
                            
                        Button("testJsonSerialize_additionalParams")
                            .fontSize(10).width(100.percent).margin(2)
                            .id("testJsonSerialize_additionalParams")
                            .onClick {
                                =>
                                    AuthorizationRequestTestInit()
                                    TEST_ADDITIONAL_PARAMS = HashMap<String, String>()
                                    TEST_ADDITIONAL_PARAMS.add("test_key1", "test_value1")
                                    TEST_ADDITIONAL_PARAMS.add("test_key2", "test_value2")
                                    var copy: AuthorizationRequest = serializeDeserialize(
                                        mRequestBuilder
                                            .setAdditionalParameters(TEST_ADDITIONAL_PARAMS)
                                            .build())
                                    var copyParam = copy.additionalParameters
                                    if (copyParam.size == TEST_ADDITIONAL_PARAMS.size) {
                                        var keys = TEST_ADDITIONAL_PARAMS.keys()
                                        if (copyParam.contains(all: keys)) {
                                            resultMessage = "方法:testJsonSerialize_additionalParams =====> true"
                                        } else {
                                            resultMessage = "方法:testJsonSerialize_additionalParams =====> false"
                                        }
                                    } else {
                                        resultMessage = "方法:testJsonSerialize_additionalParams =====> false"
                                    }
                            }
                    }.width(50.percent).height(100.percent)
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
