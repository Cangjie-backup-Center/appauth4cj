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
class EndSessionResponse_EndSessionRequest2 {
    @State
    var message: String = "Hello World"
    let scroller = Scroller()
    func build() {
         Column {

            Scroll() {
                Column(2) {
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

                    Button("EndSessionRequest_test11").fontSize(14).id("EndSessionRequest_test11").onClick {
                        =>
                            var request = EndSessionRequest_Builder(TestValues.getTestServiceConfig1()).setIdTokenHint("eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2V4YW1wbGUuY29tIiwic3ViIjoiMTIzNDU2Nzg5IiwiYXVkIjoiY29tLmV4YW1wbGUuYXBwIiwiaWF0IjoxNTE2MjM5MDIyLCJleHAiOjE1MTYyNDI2MjIsIm5vbmNlIjpudWxsfQ").build()
                            var serialize = request.jsonSerialize()

                            var de = EndSessionRequest.jsonDeserialize(serialize)


                            message = " jsonDeserialize :  ${de.getState()}  ${de.getIdTokenHint()}"
                    }

                    Button("EndSessionRequest_test12").fontSize(14).id("EndSessionRequest_test12").onClick {
                        =>
                            var s = ""
                            var z = JsonString(s)
                            message = " jsonSerializeString: ${z.toString()}"
                    }

                    Button("EndSessionResponse_test13").fontSize(14).id("EndSessionResponse_test13").onClick {
                        =>
                        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())

                        var request = requestBuilder.build()

                        var responce = EndSessionResponse_Builder(request).setState(request.getState()).build()
                        message = responce.jsonSerialize().toString()
                    }

                    Button("EndSessionResponse_test14").fontSize(14).id("EndSessionResponse_test14").onClick {
                        =>
                        var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())

                        var request = requestBuilder.build()

                        var responce = EndSessionResponse_Builder(request).setState(request.getState()).build()
                        var endSessionResponseJson: JsonObject = responce.jsonSerialize()
                        var responce2 = EndSessionResponse.jsonDeserialize(endSessionResponseJson)
                        message = " jsonDeserialize :  ${responce2.getState()}  ${responce2.request.getState()} ${responce2.request.getIdTokenHint()}"
                    }
                    Button("EndSessionRequest_test15").fontSize(14).id("EndSessionRequest_test15").onClick {
                        =>
                         var requestBuilder = EndSessionRequest_Builder(TestValues.getTestServiceConfig())

                        var request = requestBuilder.build()
                        var z = request.toUri()
                        message = " uri :  ${z.getQueryParameter(EndSessionRequest.PARAM_ID_TOKEN_HINT)} xx ${request.getIdTokenHint()} xxPostLogoutRedirectUri ${z.getQueryParameter(EndSessionRequest.PARAM_POST_LOGOUT_REDIRECT_URI)} xx ${request.gePostLogoutRedirectUri().isSome()} xxstate ${z.getQueryParameter(EndSessionRequest.PARAM_STATE)} xx ${request.getState()}"

                    }
                    Text(message)


                }
                .width(100.percent)
            }
            .scrollable(ScrollDirection.Vertical)
        }
    }
}