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
public class AuthorizationRequestTest02 {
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
                    Button("testDisplay")
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
                        .fontSize(14).width(100.percent).margin(5)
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
