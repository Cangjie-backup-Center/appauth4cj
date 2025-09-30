/**
 * Created on 2025/9/23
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
import stdx.encoding.json.JsonString
import stdx.encoding.json.JsonArray
import ohos.router.Router

@Entry
@Component
public class AuthorizationServiceConfigurationTest {
        @State
    var message: String = "Hello World"
        @State
    var message2: String = "Hello World"
    @State
    var message3: String = "Hello World"
    func build() {
        Column {
            Scroll() {
                Column(2) {
                    Button("testAuthorizationServiceConfigurationConstructors")
                        .fontSize(14)
                        .id("testAuthorizationServiceConfigurationConstructors")
                        .onClick {
                            =>
                            var authUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("auth.example.com").build()
                            var tokenUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("token.example.com").build()
                            var registrationUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("register.example.com").build()
                            var endSessionUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("logout.example.com").build()

                            // 测试两个参数的构造函数
                            var config2: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(authUri, tokenUri)
                            message = "authorizationEndpoint: " + (config2.authorizationEndpoint.getOrThrow().toString() == authUri.toString()).toString() + " " + (config2.tokenEndpoint.getOrThrow().toString() == tokenUri.toString()).toString()

                            // 测试三个参数的构造函数
                            var config3: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(authUri, tokenUri, registrationUri)
                            message2 = "authorizationEndpoint: " + (config3.authorizationEndpoint.getOrThrow().toString() == authUri.toString()).toString() + " " + (config3.tokenEndpoint.getOrThrow().toString() == tokenUri.toString()).toString() + " " + (config3.registrationEndpoint.getOrThrow().toString() == registrationUri.toString()).toString()


                            // 测试四个参数的构造函数
                            var config4: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(authUri, tokenUri, registrationUri, endSessionUri)
                            message3 = "authorizationEndpoint: " + (config4.authorizationEndpoint.getOrThrow().toString() == authUri.toString()).toString() + " " + (config4.tokenEndpoint.getOrThrow().toString() == tokenUri.toString()).toString() + " " + (config4.registrationEndpoint.getOrThrow().toString() == registrationUri.toString()).toString() + " " + (config4.endSessionEndpoint.getOrThrow().toString() == endSessionUri.toString()).toString()

                        }

                    Button("testAuthorizationServiceConfigurationWithDiscoveryDoc")
                        .fontSize(14)
                        .id("testAuthorizationServiceConfigurationWithDiscoveryDoc")
                        .onClick {
                            =>
                            // 创建一个模拟的发现文档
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

                            message = "authorizationEndpoint: " + config.authorizationEndpoint.getOrThrow().toString()
                            message2 = "authorizationEndpoint: " + config.tokenEndpoint.getOrThrow().toString()
                        }

                    Button("testAuthorizationServiceConfigurationToJson")
                        .fontSize(14)
                        .id("testAuthorizationServiceConfigurationToJson")
                        .onClick {
                            =>
                                var authUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("auth.example.com").build()
                                var tokenUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("token.example.com").build()
                                var registrationUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("register.example.com").build()
                                var endSessionUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("logout.example.com").build()

                                // 测试完整的配置序列化
                                var config: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(authUri, tokenUri, registrationUri, endSessionUri)
                                var json: JsonObject = config.toJson()
                                message = json.toString()

                                var jsonString: String = config.toJsonString()
                                message2 = jsonString.toString()


                                var basicConfig: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(authUri, tokenUri)
                                var basicJson: JsonObject = basicConfig.toJson()
                                message3 = basicJson.get(AuthorizationServiceConfiguration.KEY_AUTHORIZATION_ENDPOINT).getOrThrow().toString()
                                    + basicJson.get(AuthorizationServiceConfiguration.KEY_TOKEN_ENDPOINT).getOrThrow().toString()
                                    + basicJson.get(AuthorizationServiceConfiguration.KEY_REGISTRATION_ENDPOINT).isNone().toString()
                                    + basicJson.get(AuthorizationServiceConfiguration.KEY_END_SESSION_ENPOINT).isNone().toString()
                        }

                    Button("testAuthorizationServiceConfigurationFromJson")
                        .fontSize(14)
                        .id("testAuthorizationServiceConfigurationFromJson")
                        .onClick {
                            =>
                                var authUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("auth.example.com").build()
                                var tokenUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("token.example.com").build()
                                var registrationUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("register.example.com").build()
                                var endSessionUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("logout.example.com").build()

                                var config_o: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration(authUri, tokenUri, registrationUri, endSessionUri)
                                var discoveryJson: JsonObject = config_o.toJson()

                                var config: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration.fromJson(discoveryJson)
                                var str = discoveryJson.toString()

                                var configFromObj: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration.fromJson(str)

                                var json: JsonObject = config.toJson()
                                message = json.toString()

                                var jsonString: String = configFromObj.toJsonString()
                                message2 = jsonString.toString()
                        }

                    Button("testAuthorizationServiceConfigurationExceptions")
                        .fontSize(14)
                        .id("testAuthorizationServiceConfigurationExceptions")
                        .onClick {
                            =>
                                var missingAuthJsonStr: String = "{\"tokenEndpoint\":\"https://token.example.com\"}"
                                try {
                                    var config: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration.fromJson(missingAuthJsonStr)
                                } catch (e: Exception) {
                                    message = "Exception"
                                }

                                var missingTokenJsonStr: String = "{\"authorizationEndpoint\":\"https://auth.example.com\"}"
                                try {
                                    var config: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration.fromJson(missingTokenJsonStr)
                                } catch (e: Exception) {
                                     message2 = "Exception2"
                                }

                                var invalidDiscoveryJsonStr: String = "{\"discoveryDoc\":{\"issuer\":\"https://example.com\"}}"
                                try {
                                    var config: AuthorizationServiceConfiguration = AuthorizationServiceConfiguration.fromJson(invalidDiscoveryJsonStr)
                                } catch (e: Exception) {
                                     message3 = "Exception3"
                                }
                        }
                Button("AuthorizationServiceDiscoveryTest")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("AuthorizationServiceDiscoveryTest")
                    .onClick({evt => Router.push(url: "AuthorizationServiceDiscoveryTest")})

                    Button("EndSessionRequestTestBUG")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("EndSessionRequestTestBUG")
                    .onClick({
                        =>
                            var esr:EndSessionRequest=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration()).build()
                            message = esr.jsonSerializeString()

                    })
                Text(message)
                Text(message2)
                Text(message3)
                }
            }
        }
    }
}

public func getEndSessionRequest_Builder(configuration:AuthorizationServiceConfiguration):EndSessionRequest_Builder{
    return EndSessionRequest_Builder(configuration)
}

public func getAuthorizationServiceConfiguration():AuthorizationServiceConfiguration{
    var authorizationEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/authorize")
    var tokenEndpoint:AuthUri=AuthUri.parse("https://testidp.example.com/token")
    return AuthorizationServiceConfiguration(authorizationEndpoint,tokenEndpoint)
}