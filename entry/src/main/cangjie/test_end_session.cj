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
        test01_Request()
        test02_Request()
        test03_Request()
        test04_Request()
        test05_Request()
        test06_Request()
        test07_Request()
        test08_Request()
        test09_Request()
        test10_Request()
        test11_Request()
        test12_Request()
        test13_Request()
        test14_Request()
        test15_Request()
        test16_Response()
        test17_Response()
        test18_Response()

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

    func test01_Request(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())
        var request = requestBuilder.setState(AuthorizationManagementUtil.generateRandomState()).build()


        testResultMap.add("test01_Request", request.getIdTokenHint() == "")
    }

    func test02_Request(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).build()

        testResultMap.add("test02_Request", request.gePostLogoutRedirectUri().isNone())
    }

    func test03_Request(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setIdTokenHint("https://test.issuer").build()

        testResultMap.add("test03_Request", request.getIdTokenHint().toString() == "https://test.issuer")
    }

    func test04_Request(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocales("en de fr-CA").build()
        request.uiLocales.toString()

        testResultMap.add("test04_Request_1", request.getUiLocales().size == 3)
        testResultMap.add("test04_Request_2", request.getUiLocales().contains("en"))
        testResultMap.add("test04_Request_3", request.getUiLocales().contains("de"))
        testResultMap.add("test04_Request_4", request.getUiLocales().contains("fr-CA"))
    }

    func test05_Request(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocales("").build()

        testResultMap.add("test05_Request", request.uiLocales.toString() == "")
    }

    func test06_Request(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocalesValues(["en", "de", "fr-CA"]).build()
        request.uiLocales.toString()

        testResultMap.add("test06_Request_1", request.getUiLocales().size == 3)
        testResultMap.add("test06_Request_2", request.getUiLocales().contains("en"))
        testResultMap.add("test06_Request_3", request.getUiLocales().contains("de"))
        testResultMap.add("test06_Request_4", request.getUiLocales().contains("fr-CA"))
    }

    func test07_Request(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setState("").build()

        testResultMap.add("test07_Request", request.getState() == "")
    }

    func test08_Request(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocalesValues([]).build()
        request.uiLocales.toString()

        testResultMap.add("test08_Request", request.getUiLocales().size == 0)
    }

    func test09_Request(): Unit {
        var additionalParams = HashMap<String, String>()
        additionalParams.add(EndSessionRequest.PARAM_STATE, "$TAT3")
        additionalParams.add("xxx", "$TAT2")
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setAdditionalParameters(additionalParams).build()

        testResultMap.add("test09_Request", request.geAdditionalParameters().size == 2)
    }

    func test10_Request(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig1()).setIdTokenHint("eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2V4YW1wbGUuY29tIiwic3ViIjoiMTIzNDU2Nzg5IiwiYXVkIjoiY29tLmV4YW1wbGUuYXBwIiwiaWF0IjoxNTE2MjM5MDIyLCJleHAiOjE1MTYyNDI2MjIsIm5vbmNlIjpudWxsfQ").build()
        var serializeString = request.jsonSerializeString()
    }

    func test11_Request(): Unit {
        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig1()).setIdTokenHint("eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2V4YW1wbGUuY29tIiwic3ViIjoiMTIzNDU2Nzg5IiwiYXVkIjoiY29tLmV4YW1wbGUuYXBwIiwiaWF0IjoxNTE2MjM5MDIyLCJleHAiOjE1MTYyNDI2MjIsIm5vbmNlIjpudWxsfQ").build()
        var serialize = request.jsonSerialize()
        var de = EndSessionRequest.jsonDeserialize(serialize)
        de.getState()
        de.getIdTokenHint()
    }

    func test12_Request(): Unit {

//        testResultMap.add("", false)
    }

    func test13_Request(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())
        var request = requestBuilder.build()
        var responce = EndSessionResponse_Builder(request).setState(request.getState()).build()
        responce.jsonSerialize().toString()
    }

    func test14_Request(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())
        var request = requestBuilder.build()
        var responce = EndSessionResponse_Builder(request).setState(request.getState()).build()
        var endSessionResponseJson: JsonObject = responce.jsonSerialize()
        var responce2 = EndSessionResponse.jsonDeserialize(endSessionResponseJson)
        responce2.request.getIdTokenHint()
        testResultMap.add("test14_Request", responce2.getState() == responce2.request.getState())
    }

    func test15_Request(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())
        var request = requestBuilder.build()
        var z = request.toUri()

        testResultMap.add("test15_Request_1", z.getQueryParameter(EndSessionRequest.PARAM_ID_TOKEN_HINT) == request.getIdTokenHint().getOrThrow())
        testResultMap.add("test15_Request_2", request.gePostLogoutRedirectUri().isNone())
        testResultMap.add("test15_Request_2", z.getQueryParameter(EndSessionRequest.PARAM_POST_LOGOUT_REDIRECT_URI) == "")
        testResultMap.add("test15_Request_3", z.getQueryParameter(EndSessionRequest.PARAM_STATE) == request.getState())
    }

    func test16_Response(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())
        var responce = EndSessionResponse(requestBuilder.build(), "")
        responce.getState().toString()
    }

    func test17_Response(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())
        var request = requestBuilder.setState(AuthorizationManagementUtil.generateRandomState()).build()
        var responce = EndSessionResponse_Builder(request).setState("xx").build()
        responce.getState()
    }

    func test18_Response(): Unit {
        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())
        var request = requestBuilder.setState(AuthorizationManagementUtil.generateRandomState()).build()
        var responce = EndSessionResponse_Builder(request).build()
        responce.getState().isEmpty().toString()
    }

    func name() {
    	testResultMap.add("", false)
    }
}