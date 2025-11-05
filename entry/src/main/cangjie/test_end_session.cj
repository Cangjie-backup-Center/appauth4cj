/**
 * Created on 2025/10/23
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import std.collection.*
import ohos.hilog.Hilog

import appauth.*
import stdx.encoding.json.*

@Entry
@Component
public class TestEndSession {

    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_IdTokenHint_empty()
        test02_IdTokenHint()
        test03_PostLogoutRedirectUri_unspecified()
        test04_PostLogoutRedirectUri()
        test05_UiLocales()
        test06_UiLocales_withVarargs()
        test07_UiLocales_unspecified()
        test08_UiLocales_withNullVarargsArray()
        test09_State_empty()
        test10_State()
        test11_setAdditionalParams_withBuiltInParam()
        test12_ToUri()
        test13_ToUri_uiLocalesParam()
        test14_ToUri_additionalParams()
        test15_JsonSerialize()
        test16_JsonSerialize_uiLocales()
        test17_JsonSerialize_additionalParams()
        test18_EndSessionResponse_emptyState()
        test19_EndSessionResponse_JsonSerializeDeserialize()
        test20_EndSessionResponse_FromRequestAndUri_Success()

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

                }

            Scroll() {
                Text(testResultString).id("testResultString").width(100.percent).fontSize(10)
            }
        }.width(100.percent).height(100.percent)
    }

    func test01_IdTokenHint_empty(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())
        var request = requestBuilder.setState(AuthorizationManagementUtil.generateRandomState()).build()

        testResultMap.add("test01_IdTokenHint_empty", request.getIdTokenHint() == "")
    }

    func test02_IdTokenHint(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setIdTokenHint("https://test.issuer").build()

        testResultMap.add("test02_IdTokenHint", request.getIdTokenHint().getOrThrow().toString() == "https://test.issuer")
    }

    func test03_PostLogoutRedirectUri_unspecified(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).build()

        testResultMap.add("test03_PostLogoutRedirectUri_unspecified", request.getPostLogoutRedirectUri().isNone())
    }

    func test04_PostLogoutRedirectUri(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig1()).setPostLogoutRedirectUri(TestValues.TEST_APP_REDIRECT_URI).build()

        testResultMap.add("test04_PostLogoutRedirectUri", request.getPostLogoutRedirectUri().getOrThrow().toString() == TestValues.TEST_APP_REDIRECT_URI.toString())
    }

    func test05_UiLocales(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocales("en de fr-CA").build()

        testResultMap.add("test05_UiLocales_1", request.getUiLocales().size == 3)
        testResultMap.add("test05_UiLocales_2", request.getUiLocales().contains("en"))
        testResultMap.add("test05_UiLocales_3", request.getUiLocales().contains("de"))
        testResultMap.add("test05_UiLocales_4", request.getUiLocales().contains("fr-CA"))
    }

    func test06_UiLocales_withVarargs(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocalesValues(["en", "de", "fr-CA"]).build()

        testResultMap.add("test06_UiLocales_withVarargs_1", request.getUiLocales().size == 3)
        testResultMap.add("test06_UiLocales_withVarargs_2", request.getUiLocales().contains("en"))
        testResultMap.add("test06_UiLocales_withVarargs_3", request.getUiLocales().contains("de"))
        testResultMap.add("test06_UiLocales_withVarargs_4", request.getUiLocales().contains("fr-CA"))
    }

    func test07_UiLocales_unspecified(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocales("").build()

        testResultMap.add("test07_UiLocales_unspecified", request.getUiLocales().size == 0)
    }

    func test08_UiLocales_withNullVarargsArray(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocalesValues([]).build()

        testResultMap.add("test08_UiLocales_withNullVarargsArray", request.getUiLocales().size == 0)
    }

    func test09_State_empty(): Unit {
        var request1 = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).build()
        var request2 = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setState("").build()

        testResultMap.add("test09_State_empty_1", !request1.getState().isEmpty())
        testResultMap.add("test09_State_empty_2", request2.getState().isEmpty())
        testResultMap.add("test09_State_empty_3", request2.getState().isEmpty())
    }

    func test10_State(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setState(TestValues.TEST_STATE).build()

        testResultMap.add("test10_State", request.getState() == TestValues.TEST_STATE)
    }

    func test11_setAdditionalParams_withBuiltInParam(): Unit {
        var additionalParams = HashMap<String, String>()
        additionalParams.add(EndSessionRequest.PARAM_STATE, "$TAT3")
        additionalParams.add("xxx", "$TAT2")
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setAdditionalParameters(additionalParams).build()

        testResultMap.add("test11_setAdditionalParams_withBuiltInParam", request.getAdditionalParameters().size == 2)
    }

    func test12_ToUri(): Unit {
        var requestBuilder = TestValues.getTestEndSessionRequestBuilder()
        var request = requestBuilder.build()
        var z = request.toUri()

        testResultMap.add("test12_ToUri_1", z.getQueryParameter(EndSessionRequest.PARAM_ID_TOKEN_HINT) == request.getIdTokenHint().getOrThrow())
        testResultMap.add("test12_ToUri_2", z.getQueryParameter(EndSessionRequest.PARAM_POST_LOGOUT_REDIRECT_URI) == request.getPostLogoutRedirectUri().getOrThrow().toString())
        testResultMap.add("test12_ToUri_3", z.getQueryParameter(EndSessionRequest.PARAM_STATE) == request.getState().replace("=", ""))
    }

    func test13_ToUri_uiLocalesParam(): Unit {
        var requestBuilder = TestValues.getTestEndSessionRequestBuilder().setUiLocales("en de fr-CA")
        var request = requestBuilder.build()
        var uri = request.toUri()

        testResultMap.add("test13_ToUri_uiLocalesParam_1", uri.getQueryParameterNames().contains(EndSessionRequest.PARAM_UI_LOCALES))
        testResultMap.add("test13_ToUri_uiLocalesParam_2", uri.getQueryParameter(EndSessionRequest.PARAM_UI_LOCALES) == "en de fr-CA")
    }

    func test14_ToUri_additionalParams(): Unit {
        var additionalParams = HashMap<String, String>()
        additionalParams.add("my_param", "1234")
        additionalParams.add("another_param", "5678")

        var requestBuilder = TestValues.getTestEndSessionRequestBuilder().setAdditionalParameters(additionalParams)
        var request = requestBuilder.build()
        var uri = request.toUri()

        testResultMap.add("test14_ToUri_additionalParams_1", uri.getQueryParameter("my_param") == "1234")
        testResultMap.add("test14_ToUri_additionalParams_2", uri.getQueryParameter("another_param") == "5678")
    }

    func test15_JsonSerialize(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setIdTokenHint(TestValues.TEST_ID_TOKEN).setPostLogoutRedirectUri(TestValues.TEST_APP_REDIRECT_URI)
        var request = requestBuilder.build()
        var copy = serializeDeserialize(request)

        testResultMap.add("test15_JsonSerialize_1", copy.getIdTokenHint() == TestValues.TEST_ID_TOKEN)
        testResultMap.add("test15_JsonSerialize_2", copy.getState() == request.getState())
        testResultMap.add("test15_JsonSerialize_3", copy.getPostLogoutRedirectUri().toString() == request.getPostLogoutRedirectUri().toString())
    }

    func test16_JsonSerialize_uiLocales(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocales("en de fr-CA")
        var request = requestBuilder.build()
        var copy = serializeDeserialize(request)

        testResultMap.add("test16_JsonSerialize_uiLocales_1", copy.getUiLocales().size == 3)
        testResultMap.add("test16_JsonSerialize_uiLocales_2", copy.getUiLocales().contains("en"))
        testResultMap.add("test16_JsonSerialize_uiLocales_3", copy.getUiLocales().contains("de"))
        testResultMap.add("test16_JsonSerialize_uiLocales_4", copy.getUiLocales().contains("fr-CA"))
    }

    func test17_JsonSerialize_additionalParams(): Unit {
        var additionalParams = HashMap<String, String>()
        additionalParams.add("my_param", "1234")
        additionalParams.add("another_param", "5678")

        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setAdditionalParameters(additionalParams)
        var request = requestBuilder.build()
        var copy = serializeDeserialize(request)

        var copyMap = copy.getAdditionalParameters()
        testResultMap.add("test17_JsonSerialize_additionalParams_1", copyMap.size == additionalParams.size)
        testResultMap.add("test17_JsonSerialize_additionalParams_2", copyMap.contains(all: additionalParams.keys()))
    }

    func test18_EndSessionResponse_emptyState(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())
        var response = EndSessionResponse(requestBuilder.build(), "")
        testResultMap.add("test18_EndSessionResponse_emptyState_1", response.getState().isEmpty())

        var request2 = TestValues.getTestEndSessionRequestBuilder().setIdTokenHint("test18_EndSessionResponse_emptyState").build()
        var response2 = EndSessionResponse_Builder(requestBuilder.build()).setRequest(request2).build()

        testResultMap.add("test18_EndSessionResponse_emptyState_2", response.request.getIdTokenHint() == "test18_EndSessionResponse_emptyState")
    }

    func test19_EndSessionResponse_JsonSerializeDeserialize(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setIdTokenHint(TestValues.TEST_ID_TOKEN).setPostLogoutRedirectUri(TestValues.TEST_APP_REDIRECT_URI)
        var request = requestBuilder.build()
        var response = EndSessionResponse_Builder(request).setState("test19").build()

        var responseString = response.jsonSerializeString()
        var responseDes = EndSessionResponse.jsonDeserialize(responseString)

        testResultMap.add("test19_EndSessionResponse_JsonSerializeDeserialize_1", responseDes.state == response.state)
        testResultMap.add("test19_EndSessionResponse_JsonSerializeDeserialize_2", responseDes.request.getPostLogoutRedirectUri().toString() == response.request.getPostLogoutRedirectUri().toString())
        testResultMap.add("test19_EndSessionResponse_JsonSerializeDeserialize_3", responseDes.request.getState() == response.request.getState())
        testResultMap.add("test19_EndSessionResponse_JsonSerializeDeserialize_4", responseDes.request.getIdTokenHint() == response.request.getIdTokenHint())

        try {
            var testObj = JsonObject()
        var responseDes2 = EndSessionResponse.jsonDeserialize(testObj)
            testResultMap.add("test19_EndSessionResponse_JsonSerializeDeserialize_5", false)
        } catch (e: IllegalArgumentException) {
            testResultMap.add("test19_EndSessionResponse_JsonSerializeDeserialize_5", true)
        }
    }

    func test20_EndSessionResponse_FromRequestAndUri_Success(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setIdTokenHint(TestValues.TEST_ID_TOKEN).setPostLogoutRedirectUri(TestValues.TEST_APP_REDIRECT_URI)
        var request = requestBuilder.build()
        var endSessionResponse = EndSessionResponse_Builder(request).setState("test20").build()

        var endSessionUri = Uri_Builder().appendQueryParameter(EndSessionResponse.KEY_STATE, "test20").build()
        var endSessionResponseDeserialized = EndSessionResponse_Builder(request).fromUri(endSessionUri).build()

        testResultMap.add("test20_EndSessionResponse_FromRequestAndUri_Success_1", endSessionResponseDeserialized.state == endSessionResponse.state)
        testResultMap.add("test20_EndSessionResponse_FromRequestAndUri_Success_2", endSessionResponseDeserialized.request.getPostLogoutRedirectUri().toString() == endSessionResponse.request.getPostLogoutRedirectUri().toString())
        testResultMap.add("test20_EndSessionResponse_FromRequestAndUri_Success_3", endSessionResponseDeserialized.request.getState() == endSessionResponse.request.getState())
        testResultMap.add("test20_EndSessionResponse_FromRequestAndUri_Success_4", endSessionResponseDeserialized.request.getIdTokenHint() == endSessionResponse.request.getIdTokenHint())
    }

    private func serializeDeserialize(request: EndSessionRequest): EndSessionRequest {
    	EndSessionRequest.jsonDeserialize(request.jsonSerializeString())
    }
}