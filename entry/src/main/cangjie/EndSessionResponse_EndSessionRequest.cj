/**
 * Created on 2025/3/18
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import ohos.router.Router
import appauth.EndSessionRequest_Builder
import appauth.EndSessionResponse
import appauth.AuthorizationManagementUtil
import appauth.EndSessionResponse_Builder
import std.collection.HashMap
import appauth.EndSessionRequest
import stdx.encoding.json.JsonValue
import stdx.encoding.json.JsonString
import ohos.hilog.Hilog

@Entry
@Component
class EndSessionResponse_EndSessionRequest {
    @State
    var message: String = "Hello World"
    let scroller = Scroller()
    func build() {
         Column {

            Scroll() {
                Column(2) {
                    Text(message)
                    Button("state_None").fontSize(14).id("state_None").onClick {
                        =>
                        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())
                        var responce = EndSessionResponse(requestBuilder.build(), "")
                        message = responce.getState().toString()

                    }
                    Button("EndSessionResponse_test1").fontSize(14).id("EndSessionResponse_test1").onClick {
                        =>
                        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())

                        var request = requestBuilder.setState(AuthorizationManagementUtil.generateRandomState()).build()

                        var responce = EndSessionResponse_Builder(request).setState("xx").build()
                        message = responce.getState()
                    }
 Button("EndSessionResponse_test2").fontSize(14).id("EndSessionResponse_test2").onClick {
                        =>
                        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())

                        var request = requestBuilder.setState(AuthorizationManagementUtil.generateRandomState()).build()

                        var responce = EndSessionResponse_Builder(request).build()
                        message = responce.getState().isEmpty().toString()
                    }

                    Button("tt").fontSize(14).id("tt").onClick {
                        =>

                        message = "JsonValue.fromStr(s).toString()"

                    }
                    Button("EndSessionRequest_test1").fontSize(14).id("EndSessionRequest_test1").onClick {
                        =>
                        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())

                        var request = requestBuilder.setState(AuthorizationManagementUtil.generateRandomState()).build()

                        message = request.getIdTokenHint().toString()
                    }

                    Button("EndSessionRequest_test2").fontSize(14).id("EndSessionRequest_test2").onClick {
                        =>
                        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).build()

                        message = request.gePostLogoutRedirectUri().isNone().toString()
                    }

                    Button("EndSessionRequest_test3").fontSize(14).id("EndSessionRequest_test3").onClick {
                        =>
                         var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setIdTokenHint("https://test.issuer").build()
                        message = " IdTokenHint: " + request.getIdTokenHint().toString()
                    }

                    Button("EndSessionRequest_test4").fontSize(14).id("EndSessionRequest_test4").onClick {
                        =>
                         var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocales("en de fr-CA").build()
                        message = " UiLocales: " + request.uiLocales.toString() + "size: " + request.getUiLocales().size.toString()
                            + "contains :  ${request.getUiLocales().contains("en")} ${request.getUiLocales().contains("de")} ${request.getUiLocales().contains("fr-CA")}"
                    }
                    Button("EndSessionRequest_test5").fontSize(14).id("EndSessionRequest_test5").onClick {
                        =>
                         var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocales("").build()
                        message = " UiLocales: " + request.uiLocales.toString()
                    }
                    Button("EndSessionRequest_test6").fontSize(14).id("EndSessionRequest_test6").onClick {
                        =>
                         var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocalesValues(["en", "de", "fr-CA"]).build()
                        message = " UiLocales: " + request.uiLocales.toString() + "size: " + request.getUiLocales().size.toString()
                            + "contains :  ${request.getUiLocales().contains("en")} ${request.getUiLocales().contains("de")} ${request.getUiLocales().contains("fr-CA")}"
                    }

                    Button("EndSessionRequest_test7").fontSize(14).id("EndSessionRequest_test7").onClick {
                        =>
                         var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setState("").build()
                        message = " state: " + request.uiLocales.toString()
                    }

                    Button("EndSessionRequest_test8").fontSize(14).id("EndSessionRequest_test8").onClick {
                        =>
                         var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocalesValues([]).build()
                        message = " UiLocales: " + request.uiLocales.toString() + "size: " + request.getUiLocales().size.toString()
                    }

                    Button("EndSessionRequest_test9").fontSize(14).id("EndSessionRequest_test9").onClick {
                        =>
                            var additionalParams = HashMap<String, String>()

                            additionalParams.add(EndSessionRequest.PARAM_STATE, "$TAT3")
                            additionalParams.add("xxx", "$TAT2")
                            var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setAdditionalParameters(additionalParams).build()
                            message = " additionalParameters: " + request.geAdditionalParameters().size.toString()
                    }
                    Button("EndSessionRequest_test10").fontSize(14).id("EndSessionRequest_test10").onClick {
                        =>
                            var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig1()).setIdTokenHint("eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2V4YW1wbGUuY29tIiwic3ViIjoiMTIzNDU2Nzg5IiwiYXVkIjoiY29tLmV4YW1wbGUuYXBwIiwiaWF0IjoxNTE2MjM5MDIyLCJleHAiOjE1MTYyNDI2MjIsIm5vbmNlIjpudWxsfQ").build()
                            var serializeString = request.jsonSerializeString()

                            message = " jsonSerializeString: ${serializeString}"
                    }

                    Button("EndSessionRequest_test11").fontSize(14).id("EndSessionRequest_test10").onClick {
                        =>
                            var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig1()).setIdTokenHint("eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2V4YW1wbGUuY29tIiwic3ViIjoiMTIzNDU2Nzg5IiwiYXVkIjoiY29tLmV4YW1wbGUuYXBwIiwiaWF0IjoxNTE2MjM5MDIyLCJleHAiOjE1MTYyNDI2MjIsIm5vbmNlIjpudWxsfQ").build()
                            var serialize = request.jsonSerialize()

                            var de = EndSessionRequest.jsonDeserialize(serialize)


                            message = " jsonDeserialize :  ${de.getState()}  ${de.getIdTokenHint()}"
                    }

                    Button("EndSessionRequest_test12").fontSize(14).id("EndSessionRequest_test10").onClick {
                        =>
                            var s = ""
                            var z = JsonString(s)
                            message = " jsonSerializeString: ${z.toString()}"
                    }

                }
                .width(100.percent)
            }
            .scrollable(ScrollDirection.Vertical)
        }
    }
}