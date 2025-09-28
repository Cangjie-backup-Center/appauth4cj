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
public class AuthorizationRequestTest03 {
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
                    Button("testUiLocales_empty")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testUiLocales_empty")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()

                                try {
                                	var req: AuthorizationRequest = mRequestBuilder
                                    .setUiLocales("")
                                    .build()
                                    resultMessage = "方法:testUiLocales_empty =====> false"
                                } catch (e: NoneValueException) {
                                	resultMessage = "方法:testUiLocales_empty =====> true"
                                }
                        }

                    Button("testUiLocales_withVarargs")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testUiLocales_withVarargs")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var req: AuthorizationRequest = mRequestBuilder
                                    .setUiLocalesValues("en", "de", "fr-CA")
                                    .build()
                                if (req.uiLocales == "en de fr-CA" &&
                                    req.getUiLocales().contains("en") &&
                                    req.getUiLocales().contains("de") &&
                                    req.getUiLocales().contains("fr-CA")) {
                                	resultMessage = "方法:testUiLocales_withVarargs =====> true"
                                } else {
                                	resultMessage = "方法:testUiLocales_withVarargs =====> false"
                                }
                        }

                    Button("testUiLocales_withNullVarargsArray")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testUiLocales_withNullVarargsArray")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                try {
                                	var req: AuthorizationRequest = mRequestBuilder
                                    .setUiLocalesValues("en", "")
                                    .build()
                                    resultMessage = "方法:testUiLocales_withNullVarargsArray =====> false"
                                } catch (e: NoneValueException) {
                                	resultMessage = "方法:testUiLocales_withNullVarargsArray =====> true"
                                }
                        }

                    Button("testUiLocales_withIterable")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testUiLocales_withIterable")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var req: AuthorizationRequest = mRequestBuilder
                                    .setUiLocalesValues("en", "de", "fr-CA")
                                    .build()
                                if (req.uiLocales == "en de fr-CA" &&
                                    req.getUiLocales().contains("en") &&
                                    req.getUiLocales().contains("de") &&
                                    req.getUiLocales().contains("fr-CA")) {
                                	resultMessage = "方法:testUiLocales_withIterable =====> true"
                                } else {
                                	resultMessage = "方法:testUiLocales_withIterable =====> false"
                                }
                        }

                    Button("testUiLocales_withIterableContainingEmptyValue")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testUiLocales_withIterableContainingEmptyValue")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var arr = ArrayList<String>()
                                arr.add("en")
                                arr.add("")
                                try {
                                	var request = mRequestBuilder
                                    .setUiLocalesValues(arr.toArray())
                                    .build()
                                    resultMessage = "方法:testUiLocales_withIterableContainingEmptyValue =====> false"
                                } catch (e: NoneValueException) {
                                	resultMessage = "方法:testUiLocales_withIterableContainingEmptyValue =====> true"
                                }
                        }

                    Button("testRedirectUri_fromConstructor")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testRedirectUri_fromConstructor")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder.build()
                                if (request.redirectUri.toString() == TestValues.TEST_APP_REDIRECT_URI.toString()) {
                                	resultMessage = "方法:testRedirectUri_fromConstructor =====> true"
                                } else {
                                	resultMessage = "方法:testRedirectUri_fromConstructor =====> false"
                                }
                        }

                    Button("testBuilder_emptyResponseMode")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testBuilder_emptyResponseMode")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                try {
                                	var request = mRequestBuilder
                                    .setResponseMode("")
                                    .build()
                                    resultMessage = "方法:testBuilder_emptyResponseMode =====> false"
                                } catch (e: NoneValueException) {
                                	resultMessage = "方法:testBuilder_emptyResponseMode =====> true"
                                }
                        }

                    Button("testResponseType")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testResponseType")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder.build()
                                if (request.responseType == ResponseTypeValues.CODE) {
                                	resultMessage = "方法:testResponseType =====> true"
                                } else {
                                	resultMessage = "方法:testResponseType =====> false"
                                }
                        }

                    Button("testScope_empty")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testScope_empty")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder
                                    .setScopes()
                                    .build()
                                if (request.scope.isEmpty()) {
                                	resultMessage = "方法:testScope_empty =====> true"
                                } else {
                                	resultMessage = "方法:testScope_empty =====> false"
                                }
                        }

                    Button("testState_autoGenerated")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testState_autoGenerated")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder.build()
                                if (request.state.size != 0) {
                                	resultMessage = "方法:testState_autoGenerated =====> true"
                                } else {
                                	resultMessage = "方法:testState_autoGenerated =====> false"
                                }
                        }

                    Button("testNonce_autoGenerated")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testNonce_autoGenerated")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder.build()
                                if (request.nonce.size != 0) {
                                	resultMessage = "方法:testNonce_autoGenerated =====> true"
                                } else {
                                	resultMessage = "方法:testNonce_autoGenerated =====> false"
                                }
                        }

                    Button("testClaims_unspecified")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testClaims_unspecified")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder.build()
                                if (request.claims.toString().isEmpty()) {
                                	resultMessage = "方法:testClaims_unspecified =====> true"
                                } else {
                                	resultMessage = "方法:testClaims_unspecified =====> false"
                                }
                        }

                    Button("testClaims")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testClaims")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var claims: JsonObject = JsonValue.fromStr(TEST_CLAIMS).asObject()
                                var req: AuthorizationRequest = mRequestBuilder
                                    .setClaims(claims)
                                    .build()
                                // claims不能从JsonObject通过asString转jsonString格式?? 因为原本就是jsonString格式吗？
                                if (req.claims.toString() == claims.toString()) {
                                	resultMessage = "方法:testClaims =====> true"
                                } else {
                                	resultMessage = "方法:testClaims =====> false"
                                }
                        }

                    Button("testClaimsLocales_unspecified")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testClaimsLocales_unspecified")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var request: AuthorizationRequest = mRequestBuilder.build()
                                if (request.claimsLocales.isEmpty() && request.getClaimsLocales().isEmpty()) {
                                	resultMessage = "方法:testClaimsLocales_unspecified =====> true"
                                } else {
                                	resultMessage = "方法:testClaimsLocales_unspecified =====> false"
                                }
                        }

                    Button("testClaimsLocales")
                        .fontSize(14).width(100.percent).margin(5)
                        .id("testClaimsLocales")
                        .onClick {
                            =>
                                AuthorizationRequestTestInit()
                                var arr = ArrayList<String>()
                                arr.add("en")
                                arr.add("de")
                                arr.add("fr-CA")
                                var req: AuthorizationRequest = mRequestBuilder
                                    .setClaimsLocales(arr.toArray())
                                    .build()
                                if (req.claimsLocales == "en de fr-CA" &&
                                    req.getClaimsLocales().contains("en") &&
                                    req.getClaimsLocales().contains("de") &&
                                    req.getClaimsLocales().contains("fr-CA")) {
                                	resultMessage = "方法:testClaimsLocales =====> true"
                                } else {
                                	resultMessage = "方法:testClaimsLocales =====> false"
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
