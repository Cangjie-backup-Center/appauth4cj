/**
 * Created on 2025/10/23
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog

import std.collection.*
import stdx.encoding.json.*

import appauth.*

@Entry
@Component
public class TestAuthorizationException {
    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_GeneralExceptionCreation()
        test02_AuthorizationRequestErrors()
        test03_TokenRequestErrors()
        test04_RegistrationRequestErrors()
        test05_JsonSerialization()
        test06_FromOAuthTemplate()
        test07_EqualsAndHashCode()
        test08_ToString()
        test09_EdgeCases()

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

    func test01_GeneralExceptionCreation(): Unit {
        var ex1: AuthorizationException = AuthorizationException.GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT

        testResultMap.add("test01_GeneralExceptionCreation_1", ex1.typeValue == AuthorizationException.TYPE_GENERAL_ERROR)
        testResultMap.add("test01_GeneralExceptionCreation_2", ex1.code == 0)
        testResultMap.add("test01_GeneralExceptionCreation_3", ex1.errorDescription == "Invalid discovery document")

        var ex2: AuthorizationException = AuthorizationException.GENERAL_ERRORS_USER_CANCELED_AUTH_FLOW

        testResultMap.add("test01_GeneralExceptionCreation_4", ex2.typeValue == AuthorizationException.TYPE_GENERAL_ERROR)
        testResultMap.add("test01_GeneralExceptionCreation_5", ex2.code == 1)
        testResultMap.add("test01_GeneralExceptionCreation_6", ex2.errorDescription == "User cancelled flow")
    }

    func test02_AuthorizationRequestErrors(): Unit {
        var ex1: AuthorizationException = AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST

        testResultMap.add("test02_AuthorizationRequestErrors_1", ex1.typeValue == AuthorizationException.TYPE_OAUTH_AUTHORIZATION_ERROR)
        testResultMap.add("test02_AuthorizationRequestErrors_2", ex1.code == 1000)
        testResultMap.add("test02_AuthorizationRequestErrors_3", ex1.error == "invalid_request")

        var ex2: AuthorizationException = AuthorizationException.byStringAuthorizationRequestErrors("invalid_request")

        testResultMap.add("test02_AuthorizationRequestErrors_4", ex2.equals(AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST))

        var ex3: AuthorizationException = AuthorizationException.byStringAuthorizationRequestErrors("unknown_error")

        testResultMap.add("test02_AuthorizationRequestErrors_5", ex3.equals(AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_OTHER))
    }

    func test03_TokenRequestErrors(): Unit {
        var ex1: AuthorizationException = AuthorizationException.TOKEN_REQUEST_ERRORS_INVALID_REQUEST

        testResultMap.add("test03_TokenRequestErrors_1", ex1.typeValue == AuthorizationException.TYPE_OAUTH_TOKEN_ERROR)
        testResultMap.add("test03_TokenRequestErrors_2", ex1.code == 2000)
        testResultMap.add("test03_TokenRequestErrors_3", ex1.error == "invalid_request")

        var ex2: AuthorizationException = AuthorizationException.byStringTokenRequestErrors("invalid_request")

        testResultMap.add("test03_TokenRequestErrors_4", ex2.equals(AuthorizationException.TOKEN_REQUEST_ERRORS_INVALID_REQUEST))

        var ex3: AuthorizationException = AuthorizationException.byStringTokenRequestErrors("unknown_error")

        testResultMap.add("test03_TokenRequestErrors_5", ex3.equals(AuthorizationException.TOKEN_REQUEST_ERRORS_OTHER))
    }

    func test04_RegistrationRequestErrors(): Unit {
        var ex1: AuthorizationException = AuthorizationException.REGISTRATION_REQUEST_ERRORS_INVALID_REQUEST

        testResultMap.add("test04_RegistrationRequestErrors_1", ex1.typeValue == AuthorizationException.TYPE_OAUTH_REGISTRATION_ERROR)
        testResultMap.add("test04_RegistrationRequestErrors_2", ex1.code == 4000)
        testResultMap.add("test04_RegistrationRequestErrors_3", ex1.error == "invalid_request")

        var ex2: AuthorizationException = AuthorizationException.byStringRegistrationRequestErrors("invalid_request")

        testResultMap.add("test04_RegistrationRequestErrors_4", ex2.equals(AuthorizationException.REGISTRATION_REQUEST_ERRORS_INVALID_REQUEST))

        var ex3: AuthorizationException = AuthorizationException.byStringRegistrationRequestErrors("unknown_error")

        testResultMap.add("test04_RegistrationRequestErrors_5", ex3.equals(AuthorizationException.REGISTRATION_REQUEST_ERRORS_OTHER))
    }

    func test05_JsonSerialization(): Unit {
        var ex: AuthorizationException = AuthorizationException.GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT
        ex.errorUri = Uri_Builder().setScheme("http").decodedAuthority("example.com").build()

        var jsonString: String = ex.toJsonString()

        testResultMap.add("test05_JsonSerialization_1", jsonString.contains("\"type\":0"))
        testResultMap.add("test05_JsonSerialization_2", jsonString.contains("\"code\":0"))
        testResultMap.add("test05_JsonSerialization_3", jsonString.contains("\"errorDescription\":\"Invalid discovery document\""))

        var jsonStr: String = "{\"type\":0,\"code\":0,\"errorDescription\":\"Invalid discovery document\",\"errorUri\":\"https://123.com\"}"
        var exFromJson: AuthorizationException = AuthorizationException.fromJson(jsonStr)

        testResultMap.add("test05_JsonSerialization_4", exFromJson.typeValue == 0)
        testResultMap.add("test05_JsonSerialization_5", exFromJson.code == 0)
        testResultMap.add("test05_JsonSerialization_6", exFromJson.errorDescription == "\"Invalid discovery document\"")

        var jsonObj: JsonObject = ex.toJson()
        var exFromJsonObject: AuthorizationException = AuthorizationException.fromJson(jsonObj)

        testResultMap.add("test05_JsonSerialization_7", exFromJsonObject.equals(ex))
    }

    func test06_FromOAuthTemplate(): Unit {
        var baseEx: AuthorizationException = AuthorizationException.AUTHORIZATION_REQUEST_ERRORS_INVALID_REQUEST
        var newEx: AuthorizationException = AuthorizationException.fromOAuthTemplate(baseEx, "", "", Uri_Builder().build())

        testResultMap.add("test06_FromOAuthTemplate_1", newEx.typeValue == baseEx.typeValue)
        testResultMap.add("test06_FromOAuthTemplate_2", newEx.code == baseEx.code)
        testResultMap.add("test06_FromOAuthTemplate_3", newEx.error == baseEx.error)
        testResultMap.add("test06_FromOAuthTemplate_4", newEx.errorDescription == baseEx.errorDescription)

        var customEx: AuthorizationException = AuthorizationException.fromOAuthTemplate(baseEx, "custom_error",
            "custom_description", Uri_Builder().decodedAuthority("example.com").build())

        testResultMap.add("test06_FromOAuthTemplate_5", customEx.typeValue == baseEx.typeValue)
        testResultMap.add("test06_FromOAuthTemplate_6", customEx.code == baseEx.code)
        testResultMap.add("test06_FromOAuthTemplate_7", customEx.error == "custom_error")
        testResultMap.add("test06_FromOAuthTemplate_8", customEx.errorDescription == "custom_description")
    }

    func test07_EqualsAndHashCode(): Unit {
        var ex1: AuthorizationException = AuthorizationException.GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT
        var ex2: AuthorizationException = AuthorizationException.GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT

        testResultMap.add("test07_EqualsAndHashCode_1", ex1.equals(ex2))
        testResultMap.add("test07_EqualsAndHashCode_2", ex1.hashCode() == ex2.hashCode())

        var ex3: AuthorizationException = AuthorizationException.GENERAL_ERRORS_USER_CANCELED_AUTH_FLOW

        testResultMap.add("test07_EqualsAndHashCode_3", !ex1.equals(ex3))
        testResultMap.add("test07_EqualsAndHashCode_4", ex1.hashCode() != ex3.hashCode())

        var obj: Object = Object()

        testResultMap.add("test07_EqualsAndHashCode_5", !ex1.equals(obj))
    }

    func test08_ToString(): Unit {
        var ex: AuthorizationException = AuthorizationException.GENERAL_ERRORS_INVALID_DISCOVERY_DOCUMENT
        var str: String = ex.toString()

        testResultMap.add("test08_ToString_1", str.contains("AuthorizationException:"))
        testResultMap.add("test08_ToString_2", str.contains("\"type\":0"))
        testResultMap.add("test08_ToString_3", str.contains("\"code\":0"))
        testResultMap.add("test08_ToString_4", str.contains("Invalid discovery document"))
    }

    func test09_EdgeCases(): Unit {
        try {
            AuthorizationException.fromJson("")
            testResultMap.add("test09_EdgeCases_1", false)
        } catch (e: NoneValueException) {
            testResultMap.add("test09_EdgeCases_1", false)
        }

        var emptyList: ArrayList<AuthorizationException> = ArrayList<AuthorizationException>(0)
        var map: Map<String, AuthorizationException> = AuthorizationException.exceptionMapByString(emptyList)

        testResultMap.add("test09_EdgeCases_2", map.size == 0)
    }
}