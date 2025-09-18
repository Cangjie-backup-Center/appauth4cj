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

@Entry
@Component
class EndSessionResponse_EndSessionRequest {
    @State
    var message: String = "Hello World"
    let scroller = Scroller()
    func build() {
         Column {

            Scroll() {
                Column(20) {
                    Text(message)
                    Button("state None").fontSize(14).onClick {
                        =>
                        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())
                        var responce = EndSessionResponse(requestBuilder.build(), "")
                        message = responce.getState().toString()

                    }
                    Button("EndSessionResponse test1").fontSize(14).onClick {
                        =>
                        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())

                        var request = requestBuilder.setState(AuthorizationManagementUtil.generateRandomState()).build()

                        var responce = EndSessionResponse_Builder(request).setState("xx").build()
                        message = responce.getState()
                    }
 Button("EndSessionResponse test2").fontSize(14).onClick {
                        =>
                        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())

                        var request = requestBuilder.setState(AuthorizationManagementUtil.generateRandomState()).build()

                        var responce = EndSessionResponse_Builder(request).build()
                        message = responce.getState().isEmpty().toString()
                    }

                    Button("tt").fontSize(14).onClick {
                        =>

                        message = "JsonValue.fromStr(s).toString()"

                    }
                    Button("EndSessionRequest test1").fontSize(14).onClick {
                        =>
                        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())

                        var request = requestBuilder.setState(AuthorizationManagementUtil.generateRandomState()).build()

                        message = request.getIdTokenHint().toString()
                    }

                    Button("EndSessionRequest test2").fontSize(14).onClick {
                        =>
                        var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).build()

                        message = request.gePostLogoutRedirectUri().isNone().toString()
                    }

                    Button("EndSessionRequest test3").fontSize(14).onClick {
                        =>
                         var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setIdTokenHint("https://test.issuer").build()
                        message = " IdTokenHint: " + request.getIdTokenHint().toString()
                    }

                    Button("EndSessionRequest test4").fontSize(14).onClick {
                        =>
                         var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocales("en de fr-CA").build()
                        message = " UiLocales: " + request.uiLocales.toString() + "size: " + request.getUiLocales().size.toString()
                            + "contains :  ${request.getUiLocales().contains("en")} ${request.getUiLocales().contains("de")} ${request.getUiLocales().contains("fr-CA")}"
                    }
                    Button("EndSessionRequest test5").fontSize(14).onClick {
                        =>
                         var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocales("").build()
                        message = " UiLocales: " + request.uiLocales.toString()
                    }
                    Button("EndSessionRequest test6").fontSize(14).onClick {
                        =>
                         var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocalesValues(["en", "de", "fr-CA"]).build()
                        message = " UiLocales: " + request.uiLocales.toString() + "size: " + request.getUiLocales().size.toString()
                            + "contains :  ${request.getUiLocales().contains("en")} ${request.getUiLocales().contains("de")} ${request.getUiLocales().contains("fr-CA")}"
                    }

                    Button("EndSessionRequest test7").fontSize(14).onClick {
                        =>
                         var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setState("").build()
                        message = " state: " + request.uiLocales.toString()
                    }

                    Button("EndSessionRequest test8").fontSize(14).onClick {
                        =>
                         var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setUiLocalesValues([]).build()
                        message = " UiLocales: " + request.uiLocales.toString() + "size: " + request.getUiLocales().size.toString()
                    }

                    Button("EndSessionRequest test9").fontSize(14).onClick {
                        =>
                            var additionalParams = HashMap<String, String>()

                            additionalParams.add(EndSessionRequest.PARAM_STATE, "$TAT3")
                            additionalParams.add("xxx", "$TAT2")
                            var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setAdditionalParameters(additionalParams).build()
                            message = " additionalParameters: " + request.geAdditionalParameters().size.toString()
                    }
                    Button("EndSessionRequest test10").fontSize(14).onClick {
                        =>
                            var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setIdTokenHint("https://test.issuer").build()
//                            var serializeString = request.jsonSerializeString()
//                            var de = EndSessionRequest.jsonDeserialize(serializeString)
                            message = " jsonSerializeString: "
                    }
                }
                .width(100.percent)
            }
            .scrollable(ScrollDirection.Vertical)
        }
    }
}