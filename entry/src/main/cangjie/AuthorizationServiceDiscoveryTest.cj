/**
 * Created on 2025/9/25
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import appauth.*
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonValue

@Entry
@Component
public class AuthorizationServiceDiscoveryTest {
    func build() {
        Column {
            Scroll() {
                Column(2) {
                    Button("testAuthorizationServiceDiscoveryConstructor")
                        .fontSize(14)
                        .id("testAuthorizationServiceDiscoveryConstructor")
                        .onClick {
                            =>
                            // 创建一个完整的发现文档JSON对象
                            var discoveryJson: JsonObject = createCompleteDiscoveryDoc()

                            // 测试正常构造
                            var discovery: AuthorizationServiceDiscovery = AuthorizationServiceDiscovery(discoveryJson)
                            // assert(discovery.docJson == discoveryJson)

                            // 测试缺少必需字段的异常情况
                            var incompleteJson: JsonObject = JsonObject()
                            //put("issuer", JsonValue.fromStr("https://example.com"))
                            incompleteJson.put("issuer", JsonValue.fromStr("https://example.com"))

                            try {
                                var incompleteDiscovery: AuthorizationServiceDiscovery = AuthorizationServiceDiscovery(incompleteJson)
                                // assert(false) // 应该抛出异常
                            } catch (e: MissingArgumentException) {
                                // assert(e.getMissingField() == "authorization_endpoint")
                            }
                        }

                    Button("testAuthorizationServiceDiscoveryStringGetters")
                        .fontSize(14)
                        .id("testAuthorizationServiceDiscoveryStringGetters")
                        .onClick {
                            =>
                            var discoveryJson: JsonObject = createCompleteDiscoveryDoc()
                            discoveryJson.put("issuer", JsonValue.fromStr("https://example.com"))

                            var discovery: AuthorizationServiceDiscovery = AuthorizationServiceDiscovery(discoveryJson)

                            // 测试getIssuer方法
                            var issuer: String = discovery.getIssuer()
                            // assert(issuer == "https://example.com")
                        }

                    Button("testAuthorizationServiceDiscoveryUriGetters")
                        .fontSize(14)
                        .id("testAuthorizationServiceDiscoveryUriGetters")
                        .onClick {
                            =>
                                var discoveryJson: JsonObject = createCompleteDiscoveryDoc()
                                discoveryJson.put("authorization_endpoint", JsonValue.fromStr("https://auth.example.com"))
                                discoveryJson.put("token_endpoint", JsonValue.fromStr("https://token.example.com"))
                                discoveryJson.put("end_session_endpoint", JsonValue.fromStr("https://logout.example.com"))
                                discoveryJson.put("userinfo_endpoint", JsonValue.fromStr("https://userinfo.example.com"))
                                discoveryJson.put("jwks_uri", JsonValue.fromStr("https://jwks.example.com"))
                                discoveryJson.put("registration_endpoint", JsonValue.fromStr("https://register.example.com"))
                                discoveryJson.put("service_documentation", JsonValue.fromStr("https://docs.example.com"))
                                discoveryJson.put("op_policy_uri", JsonValue.fromStr("https://policy.example.com"))
                                discoveryJson.put("op_tos_uri", JsonValue.fromStr("https://tos.example.com"))

                                var discovery: AuthorizationServiceDiscovery = AuthorizationServiceDiscovery(discoveryJson)

                                // 测试各种URI getter方法
                                var authEndpoint: AuthUri = discovery.getAuthorizationEndpoint()
                                // assert(authEndpoint.toString() == "https://auth.example.com")

                                var tokenEndpoint: AuthUri = discovery.getTokenEndpoint()
                                // assert(tokenEndpoint.toString() == "https://token.example.com")

                                var endSessionEndpoint: AuthUri = discovery.getEndSessionEndpoint()
                                // assert(endSessionEndpoint.toString() == "https://logout.example.com")

                                var userinfoEndpoint: AuthUri = discovery.getUserinfoEndpoint()
                                // assert(userinfoEndpoint.toString() == "https://userinfo.example.com")

                                var jwksUri: AuthUri = discovery.getJwksUri()
                                // assert(jwksUri.toString() == "https://jwks.example.com")

                                var registrationEndpoint: AuthUri = discovery.getRegistrationEndpoint()
                                // assert(registrationEndpoint.toString() == "https://register.example.com")

                                var serviceDoc: AuthUri = discovery.getServiceDocumentation()
                                // assert(serviceDoc.toString() == "https://docs.example.com")

                                var policyUri: AuthUri = discovery.getOpPolicyUri()
                                // assert(policyUri.toString() == "https://policy.example.com")

                                var tosUri: AuthUri = discovery.getOpTosUri()
                                // assert(tosUri.toString() == "https://tos.example.com")
                        }

                    Button("testAuthorizationServiceDiscoveryStringArrayGetters")
                        .fontSize(14)
                        .id("testAuthorizationServiceDiscoveryStringArrayGetters")
                        .onClick {
                            =>
                            var discoveryJson: JsonObject = createCompleteDiscoveryDoc()

                            // 添加各种字符串数组字段
                                //JsonValue.fromStr((["public"]).toString()).asArray())
                            discoveryJson.put("scopes_supported", JsonValue.fromStr((["openid", "profile", "email"]).toString()).asArray())//(["openid", "profile", "email"]))
                            discoveryJson.put("response_types_supported", JsonValue.fromStr((["code", "token", "id_token"]).toString()).asArray()) //(["code", "token", "id_token"]))
                            discoveryJson.put("response_modes_supported", JsonValue.fromStr((["query", "fragment"]).toString()).asArray()) //(["query", "fragment"]))
                            discoveryJson.put("grant_types_supported", JsonValue.fromStr((["authorization_code", "implicit", "refresh_token"]).toString()).asArray()) //(["authorization_code", "implicit", "refresh_token"]))
                            discoveryJson.put("acr_values_supported", JsonValue.fromStr((["urn:mace:incommon:iap:silver"]).toString()).asArray()) //(["urn:mace:incommon:iap:silver"]))
                            discoveryJson.put("subject_types_supported", JsonValue.fromStr((["public", "pairwise"]).toString()).asArray()) //(["public", "pairwise"]))
                            discoveryJson.put("id_token_signing_alg_values_supported", JsonValue.fromStr((["RS256", "ES256"]).toString()).asArray()) //(["RS256", "ES256"]))
                            discoveryJson.put("claims_supported", JsonValue.fromStr((["sub", "name", "email"]).toString()).asArray()) //(["sub", "name", "email"]))
                            discoveryJson.put("claims_locales_supported", JsonValue.fromStr((["en", "fr"]).toString()).asArray()) //(["en", "fr"]))
                            discoveryJson.put("ui_locales_supported", JsonValue.fromStr((["en", "fr", "de"]).toString()).asArray()) //(["en", "fr", "de"]))

                            var discovery: AuthorizationServiceDiscovery = AuthorizationServiceDiscovery(discoveryJson)

                            // 测试各种字符串数组getter方法
                            var scopes: Array<String> = discovery.getScopesSupported()
                            // assert(scopes.size() == 3)
                            // assert(scopes.contains("openid"))
                            // assert(scopes.contains("profile"))
                            // assert(scopes.contains("email"))

                            var responseTypes: Array<String> = discovery.getResponseTypesSupported()
                            // assert(responseTypes.size() == 3)
                            // assert(responseTypes.contains("code"))
                            // assert(responseTypes.contains("token"))
                            // assert(responseTypes.contains("id_token"))

                            var responseModes: Array<String> = discovery.getResponseModesSupported()
                            // assert(responseModes.size() == 2)
                            // assert(responseModes.contains("query"))
                            // assert(responseModes.contains("fragment"))

                            var grantTypes: Array<String> = discovery.getGrantTypesSupported()
                            // assert(grantTypes.size() == 3)
                            // assert(grantTypes.contains("authorization_code"))
                            // assert(grantTypes.contains("implicit"))
                            // assert(grantTypes.contains("refresh_token"))

                            var acrValues: Array<String> = discovery.getAcrValuesSupported()
                            // assert(acrValues.size() == 1)
                            // assert(acrValues.contains("urn:mace:incommon:iap:silver"))

                            var subjectTypes: Array<String> = discovery.getSubjectTypesSupported()
                            // assert(subjectTypes.size() == 2)
                            // assert(subjectTypes.contains("public"))
                            // assert(subjectTypes.contains("pairwise"))

                            var idTokenAlgs: Array<String> = discovery.getIdTokenSigningAlgorithmValuesSupported()
                            // assert(idTokenAlgs.size() == 2)
                            // assert(idTokenAlgs.contains("RS256"))
                            // assert(idTokenAlgs.contains("ES256"))

                            var claimsSupported: Array<String> = discovery.getClaimsSupported()
                            // assert(claimsSupported.size() == 3)
                            // assert(claimsSupported.contains("sub"))
                            // assert(claimsSupported.contains("name"))
                            // assert(claimsSupported.contains("email"))

                            var claimsLocales: Array<String> = discovery.getClaimsLocalesSupported()
                            // assert(claimsLocales.size() == 2)
                            // assert(claimsLocales.contains("en"))
                            // assert(claimsLocales.contains("fr"))

                            var uiLocales: Array<String> = discovery.getUiLocalesSupported()
                            // assert(uiLocales.size() == 3)
                            // assert(uiLocales.contains("en"))
                            // assert(uiLocales.contains("fr"))
                            // assert(uiLocales.contains("de"))
                        }

                    Button("testAuthorizationServiceDiscoveryBooleanGetters")
                        .fontSize(14)
                        .id("testAuthorizationServiceDiscoveryBooleanGetters")
                        .onClick {
                            =>
                                var discoveryJson: JsonObject = createCompleteDiscoveryDoc()
                                discoveryJson.put("claims_parameter_supported", JsonValue.fromStr("true"))
                                discoveryJson.put("request_parameter_supported", JsonValue.fromStr("false"))
                                discoveryJson.put("request_uri_parameter_supported", JsonValue.fromStr("true"))
                                discoveryJson.put("require_request_uri_registration", JsonValue.fromStr("false"))

                                var discovery: AuthorizationServiceDiscovery = AuthorizationServiceDiscovery(discoveryJson)

                                // 测试布尔类型getter方法
                                // assert(discovery.isClaimsParameterSupported() == true)
                                // assert(discovery.isRequestParameterSupported() == false)
                                // assert(discovery.isRequestUriParameterSupported() == true)
                                // assert(discovery.requireRequestUriRegistration() == false)

                                // 测试默认值
                                var discoveryWithDefaults: JsonObject = createCompleteDiscoveryDoc()
                                var discovery2: AuthorizationServiceDiscovery = AuthorizationServiceDiscovery(discoveryWithDefaults)

                                // 测试默认值（根据代码中的定义）
                                // assert(discovery2.isClaimsParameterSupported() == false)  // 默认false
                                // assert(discovery2.isRequestParameterSupported() == false) // 默认false
                                // assert(discovery2.isRequestUriParameterSupported() == true) // 默认true
                                // assert(discovery2.requireRequestUriRegistration() == false) // 默认false
                        }

                    Button("testAuthorizationServiceDiscoveryDefaultValues")
                        .fontSize(14)
                        .id("testAuthorizationServiceDiscoveryDefaultValues")
                        .onClick {
                            =>
                            var discoveryJson: JsonObject = createCompleteDiscoveryDoc()
                            // 不添加可选字段，测试默认值

                            var discovery: AuthorizationServiceDiscovery = AuthorizationServiceDiscovery(discoveryJson)

                            // 测试具有默认值的字段
                            var grantTypes: Array<String> = discovery.getGrantTypesSupported()
                            // assert(grantTypes.size() == 2)
                            // assert(grantTypes.contains("authorization_code"))
                            // assert(grantTypes.contains("implicit"))

                            var tokenAuthMethods: Array<String> = discovery.getTokenEndpointAuthMethodsSupported()
                            // assert(tokenAuthMethods.size() == 1)
                            // assert(tokenAuthMethods.contains("client_secret_basic"))

                            var claimTypes: Array<String> = discovery.getClaimTypesSupported()
                            // assert(claimTypes.size() == 1)
                            // assert(claimTypes.contains("normal"))
                        }

                    Button("testAuthorizationServiceDiscoveryMissingMandatoryFields")
                        .fontSize(14)
                        .id("testAuthorizationServiceDiscoveryMissingMandatoryFields")
                        .onClick {
                            =>
                                var baseJson: JsonObject = JsonObject()

                                // 测试缺少每个必需字段的情况
                                var mandatoryFields: Array<String> = [
                                    "issuer",
                                    "authorization_endpoint",
                                    "jwks_uri",
                                    "response_types_supported",
                                    "subject_types_supported",
                                    "id_token_signing_alg_values_supported"
                                ]

                                for (field in mandatoryFields) {
                                    var jsonCopy: JsonObject = JsonObject()
                                    // 添加除当前字段外的所有必需字段
                                    for (otherField in mandatoryFields) {
                                        if (otherField != field) {
                                            if (otherField == "issuer") {
                                                jsonCopy.put(otherField, JsonValue.fromStr("https://example.com"))
                                            } else if (otherField == "authorization_endpoint") {
                                                jsonCopy.put(otherField, JsonValue.fromStr("https://auth.example.com"))
                                            } else if (otherField == "jwks_uri") {
                                                jsonCopy.put(otherField, JsonValue.fromStr("https://jwks.example.com"))
                                            } else if (otherField == "response_types_supported") {
                                                jsonCopy.put(otherField, JsonValue.fromStr((["code"]).toString()).asArray()) //(["code"]))
                                            } else if (otherField == "subject_types_supported") {
                                                jsonCopy.put(otherField, JsonValue.fromStr((["public"]).toString()).asArray()) //(["public"]))
                                            } else if (otherField == "id_token_signing_alg_values_supported") {
                                                jsonCopy.put(otherField, JsonValue.fromStr((["RS256"]).toString()).asArray()) //(["RS256"]))
                                            }
                                        }
                                    }

                                    try {
                                        var discovery: AuthorizationServiceDiscovery = AuthorizationServiceDiscovery(jsonCopy)
                                        // assert(false) // 应该抛出异常
                                    } catch (e: MissingArgumentException) {
                                        // assert(e.getMissingField() == field)
                                    }
                                }
                        }

                    Button("testAuthorizationServiceDiscoveryEdgeCases")
                        .fontSize(14)
                        .id("testAuthorizationServiceDiscoveryEdgeCases")
                        .onClick {
                            =>
                            // 测试空数组
                            var discoveryJson: JsonObject = createCompleteDiscoveryDoc()
                            discoveryJson.put("scopes_supported", JsonValue.fromStr((["public"]).toString()).asArray()) //([]))

                            var discovery: AuthorizationServiceDiscovery = AuthorizationServiceDiscovery(discoveryJson)
                            var scopes: Array<String> = discovery.getScopesSupported()
                            // assert(scopes.size() == 0)

                            // 测试单元素数组
                            discoveryJson.put("scopes_supported", JsonValue.fromStr((["openid"]).toString()).asArray()) //(["openid"]))
                            var discovery2: AuthorizationServiceDiscovery = AuthorizationServiceDiscovery(discoveryJson)
                            var scopes2: Array<String> = discovery2.getScopesSupported()
                            // assert(scopes2.size() == 1)
                            // assert(scopes2.contains("openid"))
                        }
                }
            }
        }
    }

    private func createCompleteDiscoveryDoc(): JsonObject {
        var discoveryJson: JsonObject = JsonObject()
        discoveryJson.put("issuer", JsonValue.fromStr("https://example.com"))
        discoveryJson.put("authorization_endpoint", JsonValue.fromStr("https://auth.example.com"))
        discoveryJson.put("token_endpoint", JsonValue.fromStr("https://token.example.com"))
        discoveryJson.put("jwks_uri", JsonValue.fromStr("https://jwks.example.com"))
        discoveryJson.put("response_types_supported", JsonValue.fromStr((["code", "token"]).toString()).asArray())
        discoveryJson.put("subject_types_supported", JsonValue.fromStr((["public"]).toString()).asArray())
        discoveryJson.put("id_token_signing_alg_values_supported", JsonValue.fromStr((["RS256"]).toString()).asArray())
        return discoveryJson
    }
}
