/**
 * Created on 2025/10/23
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import appauth.*
import std.collection.Map
import std.collection.HashMap
import std.collection.Set
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonValue
import stdx.encoding.json.*
import ohos.router.Router

import ohos.hilog.Hilog

@Entry
@Component
public class TestAuthorizationServiceConfiguration {

    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_AuthorizationServiceConfigurationConstructors()
        test02_AuthorizationServiceConfigurationWithDiscoveryDoc()
        test03_AuthorizationServiceConfigurationToJson()
        test04_AuthorizationServiceConfigurationFromJson()
        test05_AuthorizationServiceConfigurationExceptions()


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

    private func getEndSessionRequest_Builder(configuration:AuthorizationServiceConfiguration):EndSessionRequest_Builder{
        return EndSessionRequest_Builder(configuration)
    }

    private func getAuthorizationServiceConfiguration():AuthorizationServiceConfiguration{
        var authorizationEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/authorize")
        var tokenEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/token")
        return AuthorizationServiceConfiguration(authorizationEndpoint,tokenEndpoint)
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

    func test01_AuthorizationServiceConfigurationConstructors(): Unit {
        var authUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("auth.example.com").build()
        var tokenUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("token.example.com").build()
        var registrationUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("register.example.com").build()
        var endSessionUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("logout.example.com").build()

        var config2: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(authUri, tokenUri)
        testResultMap.add("test01_AuthorizationServiceConfigurationConstructors_1", config2.authorizationEndpoint.getOrThrow().toString() == authUri.toString())
        testResultMap.add("test01_AuthorizationServiceConfigurationConstructors_2", config2.tokenEndpoint.getOrThrow().toString() == tokenUri.toString())

        var config3: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(authUri, tokenUri, registrationUri)
        testResultMap.add("test01_AuthorizationServiceConfigurationConstructors_3", config3.authorizationEndpoint.getOrThrow().toString() == authUri.toString())
        testResultMap.add("test01_AuthorizationServiceConfigurationConstructors_4", config3.tokenEndpoint.getOrThrow().toString() == tokenUri.toString())

        var config4: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(authUri, tokenUri, registrationUri, endSessionUri)
        testResultMap.add("test01_AuthorizationServiceConfigurationConstructors_5", config4.authorizationEndpoint.getOrThrow().toString() == authUri.toString())
        testResultMap.add("test01_AuthorizationServiceConfigurationConstructors_6", config4.tokenEndpoint.getOrThrow().toString() == tokenUri.toString())
    }

    func test02_AuthorizationServiceConfigurationWithDiscoveryDoc(): Unit {
        var discoveryJson: JsonObject = JsonObject()
        discoveryJson.put("issuer", JsonString("https://example.com"))
        discoveryJson.put("authorization_endpoint", JsonString("https://auth.example.com"))
        discoveryJson.put("token_endpoint", JsonString("https://token.example.com"))
        discoveryJson.put("registration_endpoint", JsonString("https://test.openid.com/o/oauth/registration"))
        discoveryJson.put("end_session_endpoint", JsonString("https://test.openid.com/o/oauth/logout"))
        discoveryJson.put("jwks_uri", JsonString("https://jwks.example.com"))

        var jsonArray = JsonArray()
        jsonArray.add(JsonString("code"))
        jsonArray.add(JsonString("token"))
        discoveryJson.put("response_types_supported", jsonArray)

        var jsonArray2 = JsonArray()
        jsonArray2.add(JsonString("public"))
        discoveryJson.put("subject_types_supported", jsonArray2)


        var jsonArray3 = JsonArray()
        jsonArray3.add(JsonString("RS256"))
        discoveryJson.put("id_token_signing_alg_values_supported", jsonArray3)

        var discoveryDoc: AuthorizationServiceDiscovery = AuthorizationServiceDiscovery(discoveryJson)
        var config: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(discoveryDoc)

        var authorizationEndpoint = config.authorizationEndpoint.getOrThrow().toString().replace("\"", "")
        var tokenEndpoint = config.tokenEndpoint.getOrThrow().toString().replace("\"", "")
        var endSessionEndpoint = config.endSessionEndpoint.getOrThrow().toString().replace("\"", "")
        var registrationEndpoint = config.registrationEndpoint.getOrThrow().toString().replace("\"", "")

        testResultMap.add("test02_AuthorizationServiceConfigurationWithDiscoveryDoc_1", authorizationEndpoint == "https://auth.example.com")
        testResultMap.add("test02_AuthorizationServiceConfigurationWithDiscoveryDoc_2", tokenEndpoint == "https://token.example.com")
        testResultMap.add("test02_AuthorizationServiceConfigurationWithDiscoveryDoc_3", endSessionEndpoint == "https://test.openid.com/o/oauth/logout")
        testResultMap.add("test02_AuthorizationServiceConfigurationWithDiscoveryDoc_4", registrationEndpoint == "https://test.openid.com/o/oauth/registration")
    }

    func test03_AuthorizationServiceConfigurationToJson(): Unit {
        var authUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("auth.example.com").build()
        var tokenUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("token.example.com").build()
        var registrationUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("register.example.com").build()
        var endSessionUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("logout.example.com").build()

        var config: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(authUri, tokenUri, registrationUri, endSessionUri)
        var configJson: JsonObject = config.toJson()

        var authorizationEndpoint = configJson.get(AuthorizationServiceConfiguration.KEY_AUTHORIZATION_ENDPOINT).getOrThrow().toString().replace("\"", "")
        var tokenEndpoint = configJson.get(AuthorizationServiceConfiguration.KEY_TOKEN_ENDPOINT).getOrThrow().toString().replace("\"", "")
        var endSessionEndpoint = configJson.get(AuthorizationServiceConfiguration.KEY_END_SESSION_ENPOINT).getOrThrow().toString().replace("\"", "")
        var registrationEndpoint = configJson.get(AuthorizationServiceConfiguration.KEY_REGISTRATION_ENDPOINT).getOrThrow().toString().replace("\"", "")

        testResultMap.add("test03_AuthorizationServiceConfigurationToJson_1", authorizationEndpoint == "https://auth.example.com")
        testResultMap.add("test03_AuthorizationServiceConfigurationToJson_2", tokenEndpoint == "https://token.example.com")
        testResultMap.add("test03_AuthorizationServiceConfigurationToJson_3", endSessionEndpoint == "https://logout.example.com")
        testResultMap.add("test03_AuthorizationServiceConfigurationToJson_4", registrationEndpoint == "https://register.example.com")

        var basicConfig: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(authUri, tokenUri)
        var basicJson: JsonObject = basicConfig.toJson()

        var authorizationEndpoint2 = basicJson.get(AuthorizationServiceConfiguration.KEY_AUTHORIZATION_ENDPOINT).getOrThrow().toString().replace("\"", "")
        var tokenEndpoint2 = basicJson.get(AuthorizationServiceConfiguration.KEY_TOKEN_ENDPOINT).getOrThrow().toString().replace("\"", "")
        var endSessionEndpoint2 = basicJson.get(AuthorizationServiceConfiguration.KEY_END_SESSION_ENPOINT).isNone()
        var registrationEndpoint2 = basicJson.get(AuthorizationServiceConfiguration.KEY_REGISTRATION_ENDPOINT).isNone()

        testResultMap.add("test03_AuthorizationServiceConfigurationToJson_", authorizationEndpoint2 == "https://auth.example.com")
        testResultMap.add("test03_AuthorizationServiceConfigurationToJson_", tokenEndpoint2 == "https://token.example.com")
        testResultMap.add("test03_AuthorizationServiceConfigurationToJson_", endSessionEndpoint2)
        testResultMap.add("test03_AuthorizationServiceConfigurationToJson_", registrationEndpoint2)
    }

    func test04_AuthorizationServiceConfigurationFromJson(): Unit {
        var authUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("auth.example.com").build()
        var tokenUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("token.example.com").build()
        var registrationUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("register.example.com").build()
        var endSessionUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("logout.example.com").build()

        var config_o: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(authUri, tokenUri, registrationUri, endSessionUri)
        var discoveryJson: JsonObject = config_o.toJson()

        var config: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration.fromJson(discoveryJson)

        var str = discoveryJson.toString()
        var configFromObj: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration.fromJson(str)

        testResultMap.add("test04_AuthorizationServiceConfigurationFromJson", config.toJson().toString() == configFromObj.toJsonString())
    }

    func test05_AuthorizationServiceConfigurationExceptions(): Unit {
        var missingAuthJsonStr: String = "{\"tokenEndpoint\":\"https://token.example.com\"}"
        try {
            var config: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration.fromJson(missingAuthJsonStr)
            testResultMap.add("test05_AuthorizationServiceConfigurationExceptions_1", false)
        } catch (e: Exception) {
            testResultMap.add("test05_AuthorizationServiceConfigurationExceptions_1", true)
        }

        var missingTokenJsonStr: String = "{\"authorizationEndpoint\":\"https://auth.example.com\"}"
        try {
            var config: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration.fromJson(missingTokenJsonStr)
            testResultMap.add("test05_AuthorizationServiceConfigurationExceptions_2", false)
        } catch (e: Exception) {
            testResultMap.add("test05_AuthorizationServiceConfigurationExceptions_2", true)
        }

        var invalidDiscoveryJsonStr: String = "{\"discoveryDoc\":{\"issuer\":\"https://example.com\"}}"
        try {
            var config: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration.fromJson(invalidDiscoveryJsonStr)
            testResultMap.add("test05_AuthorizationServiceConfigurationExceptions_3", false)
        } catch (e: Exception) {
            testResultMap.add("test05_AuthorizationServiceConfigurationExceptions_3", true)
        }
    }
}