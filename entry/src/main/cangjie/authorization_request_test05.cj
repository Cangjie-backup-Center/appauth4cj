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
public class AuthorizationRequestTest05 {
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

                    Button("testJsonSerialize_claimsLocales")
                        .fontSize(14).width(100.percent).margin(5)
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

                    Button("testJsonSerialize_additionalParams")
                        .fontSize(14).width(100.percent).margin(5)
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
