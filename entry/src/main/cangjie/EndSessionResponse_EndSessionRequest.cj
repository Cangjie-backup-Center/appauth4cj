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
import std.regex.Regex
import std.regex.RegexOption
import stdx.encoding.json.JsonObject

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
//                        var s = "https://example.com"
//                        JsonValue.fromStr(s)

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
                }
                .width(100.percent)
            }
            .scrollable(ScrollDirection.Vertical)
        }
    }
}