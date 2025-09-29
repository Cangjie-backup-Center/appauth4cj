/**
 * Created on 2025/9/23
 */
package ohos_app_cangjie_entry

import appauth.*
import std.unittest.testmacro.*
import std.unittest.*
import std.collection.ArrayList
import std.collection.Map
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonValue
import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog

@Entry
@Component
class AuthorizationExceptionTest {
    @State
    var message: String = "Hello World"

    let scroller = Scroller()
    func build() {
        Column {
            Scroll() {
                Column(2) {
                    Text(message)
                    Button("testGeneralExceptionCreation")
                        .fontSize(14)
                        .id("testGeneralExceptionCreation")
                        .onClick {
                            =>
                                // 测试 GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT 异常创建
                                var ex1: AuthorizationException = AuthorizationException
                                    .GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT
                                if (ex1.typeValue == AuthorizationException.TYPE_GENERAL_ERROR && ex1.code == 0 && ex1.errorDescription == "Invalid discovery document") {
                                    message = "true"
                                } else {
                                	message = "false"
                                }

                                // 测试 GENERAL_ERRORS_USER_CANCELED_AUTH_FLOW 异常创建
                                var ex2: AuthorizationException = AuthorizationException
                                    .GENERAL_ERRORS_USER_CANCELED_AUTH_FLOW
                                if (ex2.typeValue == AuthorizationException.TYPE_GENERAL_ERROR && ex2.code == 1 && ex2.errorDescription == "User cancelled flow") {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                        }

                    Button("testAuthorizationRequestErrors")
                        .fontSize(14)
                        .id("testAuthorizationRequestErrors")
                        .onClick {
                            =>
                                // 测试 AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST 异常创建
                                var ex1: AuthorizationException = AuthorizationException
                                    .AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST

                                if (ex1.typeValue == AuthorizationException.TYPE_OAUTH_AUTHORIZATION_ERROR && ex1.code == 1000 && ex1.error == "invalid_request") {
                                    message = "true"
                                } else {
                                	message = "false"
                                }

                                // 测试 byStringAuthorizationRequestErrors 方法
                                var ex2: AuthorizationException = AuthorizationException
                                    .byStringAuthorizationRequestErrors("invalid_request")
                                if (ex2.equals(AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST)) {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }

                                // 测试未知错误类型回退到 OTHER
                                var ex3: AuthorizationException = AuthorizationException
                                    .byStringAuthorizationRequestErrors("unknown_error")
                                if (ex3.equals(AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_OTHER)) {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                        }

                    Button("testTokenRequestErrors")
                        .fontSize(14)
                        .id("testTokenRequestErrors")
                        .onClick {
                            =>
                                // 测试 TOKEN_REQUEST_ERRORS_INVALID_REQUEST 异常创建
                                var ex1: AuthorizationException = AuthorizationException
                                    .TOKEN_REQUEST_ERRORS_INVALID_REQUEST
                                if (ex1.typeValue == AuthorizationException.TYPE_OAUTH_TOKEN_ERROR && ex1.code == 2000 && ex1.error == "invalid_request") {
                                    message = "true"
                                } else {
                                	message = "false"
                                }

                                // 测试 byStringTokenRequestErrors 方法
                                var ex2: AuthorizationException = AuthorizationException.byStringTokenRequestErrors(
                                    "invalid_request")
                                if (ex2.equals(AuthorizationException.TOKEN_REQUEST_ERRORS_INVALID_REQUEST)) {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }

                                // 测试未知错误类型回退到 OTHER
                                var ex3: AuthorizationException = AuthorizationException.byStringTokenRequestErrors(
                                    "unknown_error")
                                if (ex3.equals(AuthorizationException.TOKEN_REQUEST_ERRORS_OTHER)) {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                        }

                    Button("testRegistrationRequestErrors")
                        .fontSize(14)
                        .id("testRegistrationRequestErrors")
                        .onClick {
                            =>
                                // 测试 REGISTRATION_REQUEST_ERRORS_INVALID_REQUEST 异常创建
                                var ex1: AuthorizationException = AuthorizationException
                                    .REGISTRATION_REQUEST_ERRORS_INVALID_REQUEST
                                if (ex1.typeValue == AuthorizationException.TYPE_OAUTH_REGISTRATION_ERROR && ex1.code == 4000 && ex1.error == "invalid_request") {
                                    message = "true"
                                } else {
                                	message = "false"
                                }
                                // 测试 byStringRegistrationRequestErrors 方法
                                var ex2: AuthorizationException = AuthorizationException
                                    .byStringRegistrationRequestErrors("invalid_request")
                                if (ex2.equals(AuthorizationException.REGISTRATION_REQUEST_ERRORS_INVALID_REQUEST)) {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                                // 测试未知错误类型回退到 OTHER
                                var ex3: AuthorizationException = AuthorizationException
                                    .byStringRegistrationRequestErrors("unknown_error")
                                if (ex3.equals(AuthorizationException.REGISTRATION_REQUEST_ERRORS_OTHER)) {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                        }

                    Button("testJsonSerialization")
                        .fontSize(14)
                        .id("testJsonSerialization")
                        .onClick {
                            =>
                                // 测试 toJson 和 toJsonString 方法
                                var ex: AuthorizationException = AuthorizationException
                                    .GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT

                                ex.errorUri = Uri_Builder().setScheme("http").decodedAuthority("example.com").build()

                                var jsonString: String = ex.toJsonString()
                                Hilog.info(0x0000, "putIfNotNull12301", jsonString)
                                if (jsonString.contains("\"type\":0") && jsonString.contains("\"code\":0") && jsonString.contains("\"errorDescription\":\"Invalid discovery document\"")) {
                                    message = "true"
                                } else {
                                	message = "false"
                                }

                                // 测试 fromJson(String) 方法
                                var jsonStr: String = "{\"type\":0,\"code\":0,\"errorDescription\":\"Invalid discovery document\",\"errorUri\":\"https://123.com\"}"
                                var exFromJson: AuthorizationException = AuthorizationException.fromJson(jsonStr)
                                if (exFromJson.typeValue == 0 && exFromJson.code == 0 && exFromJson.errorDescription == "\"Invalid discovery document\"") {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                                // 测试 fromJson(JsonObject) 方法
                                var jsonObj: JsonObject = ex.toJson()
                                var exFromJsonObject: AuthorizationException = AuthorizationException.fromJson(jsonObj)
                                if (exFromJsonObject.equals(ex)) {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                        }

                    Button("testFromOAuthTemplate")
                        .fontSize(14)
                        .id("testFromOAuthTemplate")
                        .onClick {
                            =>
                                // 测试 fromOAuthTemplate 方法，使用默认值
                                var baseEx: AuthorizationException = AuthorizationException
                                    .AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST
                                var newEx: AuthorizationException = AuthorizationException.fromOAuthTemplate(baseEx, "",
                                    "", Uri_Builder().build())
                                if (newEx.typeValue == baseEx.typeValue && newEx.code == baseEx.code && newEx.error == baseEx.error && newEx.errorDescription == baseEx.errorDescription) {
                                    message = "true"
                                } else {
                                	message = "false"
                                }

                                // 测试 fromOAuthTemplate 方法，使用自定义值
                                var customEx: AuthorizationException = AuthorizationException.fromOAuthTemplate(baseEx,
                                    "custom_error", "custom_description",
                                    Uri_Builder()
                                        .decodedAuthority("example.com")
                                        .build())
                                if (customEx.typeValue == baseEx.typeValue && customEx.code == baseEx.code && customEx.error == "custom_error" && customEx.errorDescription == "custom_description") {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                        }

                    Button("testEqualsAndHashCode")
                        .fontSize(14)
                        .id("testEqualsAndHashCode")
                        .onClick {
                            =>
                                // 测试相同异常实例的 equals
                                var ex1: AuthorizationException = AuthorizationException
                                    .GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT
                                var ex2: AuthorizationException = AuthorizationException
                                    .GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT
                                if (ex1.equals(ex2) && ex1.hashCode() == ex2.hashCode()) {
                                    message = "true"
                                } else {
                                	message = "false"
                                }

                                // 测试不同异常实例的 equals
                                var ex3: AuthorizationException = AuthorizationException
                                    .GENERAL_ERRORS_USER_CANCELED_AUTH_FLOW
                                if (!ex1.equals(ex3) && ex1.hashCode() != ex3.hashCode()) {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                                // 测试与非 AuthorizationException 对象的 equals
                                var obj: Object = Object()

                                if (!ex1.equals(obj)) {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                        }

                    Button("testToString")
                        .fontSize(14)
                        .id("testToString")
                        .onClick {
                            =>
                                var ex: AuthorizationException = AuthorizationException
                                    .GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT
                                    Hilog.info(0x0000, "putIfNotNull", ex.errorDescription)
                                Hilog.info(0x0000, "putIfNotNull", ex.errorDescription)
                                var str: String = ex.toString()
                                if (str.contains("AuthorizationException:") && str.contains("\"type\":0") && str.contains("\"code\":0") && str.contains("Invalid discovery document")) {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                        }

                    Button("testEdgeCases")
                        .fontSize(14)
                        .id("testEdgeCases")
                        .onClick {
                            =>
                                // 测试空 JSON 字符串
                                try {
                                    AuthorizationException.fromJson("")
                                    message = "false"
                                } catch (e: NoneValueException) {
                                    // 预期异常
                                    message = "true"
                                }

                                // 测试 exceptionMapByString 方法与空列表
                                var emptyList: ArrayList<AuthorizationException> = ArrayList<AuthorizationException>(0)
                                var map: Map<String, AuthorizationException> = AuthorizationException
                                    .exceptionMapByString(emptyList)
                                if (map.size == 0) {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                        }
                }
                .width(100.percent)
            }
            .scrollable(ScrollDirection.Vertical)
        }
    }
}
