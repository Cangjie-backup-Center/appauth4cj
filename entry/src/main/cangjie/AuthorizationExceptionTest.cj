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
import ohos.state_macro_manage.*
import ohos.component.*

@Entry
@Component
class AuthorizationExceptionTest {

    let scroller = Scroller()
    func build() {
        Column {
            Scroll() {
                Column(2) {
                    Button("testGeneralExceptionCreation")
                        .fontSize(14)
                        .id("testGeneralExceptionCreation")
                        .onClick {
                            =>
                                // 测试 GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT 异常创建
                                var ex1: AuthorizationException = AuthorizationException
                                    .GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT
                                // @Assert(ex1.typeValue == AuthorizationException.TYPE_GENERAL_ERROR)
                                // @Assert(ex1.code == 0)
                                // @Assert(ex1.errorDescription == "Invalid discovery document")

                                // 测试 GENERAL_ERRORS_USER_CANCELED_AUTH_FLOW 异常创建
                                var ex2: AuthorizationException = AuthorizationException
                                    .GENERAL_ERRORS_USER_CANCELED_AUTH_FLOW
                                // @Assert(ex2.typeValue == AuthorizationException.TYPE_GENERAL_ERROR)
                                // @Assert(ex2.code == 1)
                                // @Assert(ex2.errorDescription == "User cancelled flow")
                        }

                    Button("testAuthorizationRequestErrors")
                        .fontSize(14)
                        .id("testAuthorizationRequestErrors")
                        .onClick {
                            =>
                                // 测试 AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST 异常创建
                                var ex1: AuthorizationException = AuthorizationException
                                    .AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST
                                // @Assert(ex1.typeValue == AuthorizationException.TYPE_OAUTH_AUTHORIZATION_ERROR)
                                // @Assert(ex1.code == 1000)
                                // @Assert(ex1.error == "invalid_request")

                                // 测试 byStringAuthorizationRequestErrors 方法
                                var ex2: AuthorizationException = AuthorizationException
                                    .byStringAuthorizationRequestErrors("invalid_request")
                                // @Assert(ex2.equals(AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST))

                                // 测试未知错误类型回退到 OTHER
                                var ex3: AuthorizationException = AuthorizationException
                                    .byStringAuthorizationRequestErrors("unknown_error")
                                // @Assert(ex3.equals(AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_OTHER))
                        }

                    Button("testTokenRequestErrors")
                        .fontSize(14)
                        .id("testTokenRequestErrors")
                        .onClick {
                            =>
                                // 测试 TOKEN_REQUEST_ERRORS_INVALID_REQUEST 异常创建
                                var ex1: AuthorizationException = AuthorizationException
                                    .TOKEN_REQUEST_ERRORS_INVALID_REQUEST
                                // @Assert(ex1.typeValue == AuthorizationException.TYPE_OAUTH_TOKEN_ERROR)
                                // @Assert(ex1.code == 2000)
                                // @Assert(ex1.error == "invalid_request")

                                // 测试 byStringTokenRequestErrors 方法
                                var ex2: AuthorizationException = AuthorizationException.byStringTokenRequestErrors(
                                    "invalid_request")
                                // @Assert(ex2.equals(AuthorizationException.TOKEN_REQUEST_ERRORS_INVALID_REQUEST))

                                // 测试未知错误类型回退到 OTHER
                                var ex3: AuthorizationException = AuthorizationException.byStringTokenRequestErrors(
                                    "unknown_error")
                                // @Assert(ex3.equals(AuthorizationException.TOKEN_REQUEST_ERRORS_OTHER))
                        }

                    Button("testRegistrationRequestErrors")
                        .fontSize(14)
                        .id("testRegistrationRequestErrors")
                        .onClick {
                            =>
                                // 测试 REGISTRATION_REQUEST_ERRORS_INVALID_REQUEST 异常创建
                                var ex1: AuthorizationException = AuthorizationException
                                    .REGISTRATION_REQUEST_ERRORS_INVALID_REQUEST
                                // @Assert(ex1.typeValue == AuthorizationException.TYPE_OAUTH_REGISTRATION_ERROR)
                                // @Assert(ex1.code == 4000)
                                // @Assert(ex1.error == "invalid_request")

                                // 测试 byStringRegistrationRequestErrors 方法
                                var ex2: AuthorizationException = AuthorizationException
                                    .byStringRegistrationRequestErrors("invalid_request")
                                // @Assert(ex2.equals(AuthorizationException.REGISTRATION_REQUEST_ERRORS_INVALID_REQUEST))

                                // 测试未知错误类型回退到 OTHER
                                var ex3: AuthorizationException = AuthorizationException
                                    .byStringRegistrationRequestErrors("unknown_error")
                                // @Assert(ex3.equals(AuthorizationException.REGISTRATION_REQUEST_ERRORS_OTHER))
                        }

//                    Button("testJsonSerialization")
//                        .fontSize(14)
//                        .id("testJsonSerialization")
//                        .onClick {
//                            =>
//                                // 测试 toJson 和 toJsonString 方法
//                                var ex: AuthorizationException = AuthorizationException
//                                    .GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT
//                                var jsonString: String = ex.toJsonString()
//                                // @Assert(jsonString.contains("\"type\":0"))
//                                // @Assert(jsonString.contains("\"code\":0"))
//                                // @Assert(jsonString.contains("\"errorDescription\":\"Invalid discovery document\""))
//
//                                // 测试 fromJson(String) 方法
//                                var jsonStr: String = "{\"type\":0,\"code\":0,\"errorDescription\":\"Invalid discovery document\"}"
//                                var exFromJson: AuthorizationException = AuthorizationException.fromJson(jsonStr)
//                                // @Assert(exFromJson.typeValue == 0)
//                                // @Assert(exFromJson.code == 0)
//                                // @Assert(exFromJson.errorDescription == "Invalid discovery document")
//
//                                // 测试 fromJson(JsonObject) 方法
//                                var jsonObj: JsonObject = ex.toJson()
//                                var exFromJsonObject: AuthorizationException = AuthorizationException.fromJson(jsonObj)
//                                // @Assert(exFromJsonObject.equals(ex))
//                        }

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

                                // @Assert(newEx.typeValue == baseEx.typeValue)
                                // @Assert(newEx.code == baseEx.code)
                                // @Assert(newEx.error == baseEx.error)
                                // @Assert(newEx.errorDescription == baseEx.errorDescription)

                                // 测试 fromOAuthTemplate 方法，使用自定义值
                                var customEx: AuthorizationException = AuthorizationException.fromOAuthTemplate(baseEx,
                                    "custom_error", "custom_description",
                                    Uri_Builder()
                                        .decodedAuthority("example.com")
                                        .build())

                                // @Assert(customEx.typeValue == baseEx.typeValue)
                                // @Assert(customEx.code == baseEx.code)
                                // @Assert(customEx.error == "custom_error")
                                // @Assert(customEx.errorDescription == "custom_description")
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
                                // @Assert(ex1.equals(ex2))
                                // @Assert(ex1.hashCode() == ex2.hashCode())

                                // 测试不同异常实例的 equals
                                var ex3: AuthorizationException = AuthorizationException
                                    .GENERAL_ERRORS_USER_CANCELED_AUTH_FLOW
                                // @Assert(!ex1.equals(ex3))
                                // @Assert(ex1.hashCode() != ex3.hashCode())

                                // 测试与非 AuthorizationException 对象的 equals
                                var obj: Object = Object()
                                // @Assert(!ex1.equals(obj))
                        }

//                    Button("testToString")
//                        .fontSize(14)
//                        .id("testToString")
//                        .onClick {
//                            =>
//                                var ex: AuthorizationException = AuthorizationException
//                                    .GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT
//                                var str: String = ex.toString()
//                                // @Assert(str.contains("AuthorizationException:"))
//                                // @Assert(str.contains("\"type\":0"))
//                                // @Assert(str.contains("\"code\":0"))
//                                // @Assert(str.contains("Invalid discovery document"))
//                        }

                    Button("testEdgeCases")
                        .fontSize(14)
                        .id("testEdgeCases")
                        .onClick {
                            =>
                                // 测试空 JSON 字符串
                                try {
                                    AuthorizationException.fromJson("")
                                    // @Assert(false) // 应该抛出异常
                                } catch (e: NoneValueException) {
                                    // 预期异常
                                }

                                // 测试 exceptionMapByString 方法与空列表
                                var emptyList: ArrayList<AuthorizationException> = ArrayList<AuthorizationException>(0)
                                var map: Map<String, AuthorizationException> = AuthorizationException
                                    .exceptionMapByString(emptyList)
                                // @Assert(map.size == 0)
                        }
                }
            }
        }
    }
}
