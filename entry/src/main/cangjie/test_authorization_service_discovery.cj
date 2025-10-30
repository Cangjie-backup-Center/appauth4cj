/**
 * Created on 2025/10/23
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import std.collection.*
import stdx.encoding.json.*
import ohos.hilog.Hilog
import appauth.*

@Entry
@Component
public class TestAuthorizationServiceDiscovery {

    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_AuthorizationServiceDiscoveryConstructor()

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

    func test01_AuthorizationServiceDiscoveryConstructor(): Unit {

        var discovery: AuthorizationServiceDiscovery = TestValues.getTestDiscoveryDocument()

        var issuer: String = discovery.getIssuer()
        var authorizationEndpoint: String = discovery.getAuthorizationEndpoint().getOrThrow().toString().replace("\"", "")
        var tokenEndpoint: String = discovery.getTokenEndpoint().getOrThrow().toString().replace("\"", "")
        var userInfoEndpoint: String = discovery.getUserinfoEndpoint().getOrThrow().toString().replace("\"", "")
        var registrationEndpoint: String = discovery.getRegistrationEndpoint().getOrThrow().toString().replace("\"", "")
        var endSessionEndpoint: String = discovery.getEndSessionEndpoint().getOrThrow().toString().replace("\"", "")
        var jwksUri: String = discovery.getJwksUri().getOrThrow().toString().replace("\"", "")

        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_1", issuer == TestValues.TEST_ISSUER)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_2", authorizationEndpoint == TestValues.TEST_AUTHORIZATION_ENDPOINT)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_3", tokenEndpoint == TestValues.TEST_TOKEN_ENDPOINT)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_4", userInfoEndpoint == TestValues.TEST_USERINFO_ENDPOINT)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_5", registrationEndpoint == TestValues.TEST_REGISTRATION_ENDPOINT)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_6", endSessionEndpoint == TestValues.TEST_END_SESSION_ENDPOINT)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_7", jwksUri == TestValues.TEST_JWKS_URI)

        var responseTypesSupported: Array<String> = discovery.getResponseTypesSupported().toArray()
        var subjectTypesSupported: Array<String> = discovery.getSubjectTypesSupported().toArray()
        var idTokenSigningAlgValues: Array<String> = discovery.getIdTokenSigningAlgorithmValuesSupported().toArray()
        var scopesSupported: Array<String> = discovery.getScopesSupported().toArray()
        var tokenEndpointAuthMethods: Array<String> = discovery.getTokenEndpointAuthMethodsSupported().toArray()
        var claimsSupported: Array<String> = discovery.getClaimsSupported().toArray()

        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_8", responseTypesSupported == TestValues.TEST_RESPONSE_TYPES_SUPPORTED_ARRAY)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_9", subjectTypesSupported == TestValues.TEST_SUBJECT_TYPES_SUPPORTED_ARRAY)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_10", idTokenSigningAlgValues == TestValues.TEST_ID_TOKEN_SIGNING_ALG_VALUES_ARRAY)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_11", scopesSupported == TestValues.TEST_SCOPES_SUPPORTED_ARRAY)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_12", tokenEndpointAuthMethods == TestValues.TEST_TOKEN_ENDPOINT_AUTH_METHODS_ARRAY)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_13", claimsSupported == TestValues.TEST_CLAIMS_SUPPORTED_ARRAY)

        var responseModesSupported: ArrayList<String> = discovery.getResponseModesSupported()
        var grantTypesSupported: ArrayList<String> = discovery.getGrantTypesSupported()
        var acrValuesSupported: ArrayList<String> = discovery.getAcrValuesSupported()
        var idTokenEncryptionAlgorithmValuesSupported: ArrayList<String> = discovery.getIdTokenEncryptionAlgorithmValuesSupported()
        var idTokenEncryptionEncodingValuesSupported: ArrayList<String> = discovery.getIdTokenEncryptionEncodingValuesSupported()
        var userinfoSigningAlgorithmValuesSupported: ArrayList<String> = discovery.getUserinfoSigningAlgorithmValuesSupported()
        var userinfoEncryptionAlgorithmValuesSupported: ArrayList<String> = discovery.getUserinfoEncryptionAlgorithmValuesSupported()

        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_14", responseModesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_15", grantTypesSupported.toArray() == ["authorization_code", "implicit"])
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_16", acrValuesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_17", idTokenEncryptionAlgorithmValuesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_18", idTokenEncryptionEncodingValuesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_19", userinfoSigningAlgorithmValuesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_20", userinfoEncryptionAlgorithmValuesSupported.isEmpty())

        var userinfoEncryptionEncodingValuesSupported: ArrayList<String> = discovery.getUserinfoEncryptionEncodingValuesSupported()
        var requestObjectSigningAlgorithmValuesSupported: ArrayList<String> = discovery.getRequestObjectSigningAlgorithmValuesSupported()
        var requestObjectEncryptionAlgorithmValuesSupported: ArrayList<String> = discovery.getRequestObjectEncryptionAlgorithmValuesSupported()
        var requestObjectEncryptionEncodingValuesSupported: ArrayList<String> = discovery.getRequestObjectEncryptionEncodingValuesSupported()
        var tokenEndpointAuthSigningAlgorithmValuesSupported: ArrayList<String> = discovery.getTokenEndpointAuthSigningAlgorithmValuesSupported()
        var displayValuesSupported: ArrayList<String> = discovery.getDisplayValuesSupported()
        var claimTypesSupported: ArrayList<String> = discovery.getClaimTypesSupported()

        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_21", userinfoEncryptionEncodingValuesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_22", requestObjectSigningAlgorithmValuesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_23", requestObjectEncryptionAlgorithmValuesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_24", requestObjectEncryptionEncodingValuesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_25", tokenEndpointAuthSigningAlgorithmValuesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_26", displayValuesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_27", claimTypesSupported.toArray() == ["normal"])

        var serviceDocumentation: String = discovery.getServiceDocumentation().getOrThrow().toString().trimEnd("\"").trimStart("\"")
        var claimsLocalesSupported: ArrayList<String> = discovery.getClaimsLocalesSupported()
        var uiLocalesSupported: ArrayList<String> = discovery.getUiLocalesSupported()
        var claimsParameterSupported: Bool = discovery.isClaimsParameterSupported().getOrThrow()
        var requestParameterSupported: Bool = discovery.isRequestParameterSupported().getOrThrow()
        var requestUriParameterSupported: Bool = discovery.isRequestUriParameterSupported().getOrThrow()
        var requireRequestUriRegistration: Bool = discovery.requireRequestUriRegistration().getOrThrow()
        var opPolicyUri: ?AuthUri = discovery.getOpPolicyUri()
        var opTosUri: ?AuthUri = discovery.getOpTosUri()

        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_28", serviceDocumentation == TestValues.TEST_SUBJECT_TYPES_SUPPORTED)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_29", claimsLocalesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_30", uiLocalesSupported.isEmpty())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_31", claimsParameterSupported == false)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_32", requestParameterSupported == false)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_33", requestUriParameterSupported == true)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_34", requireRequestUriRegistration == false)
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_35", opPolicyUri.isNone())
        testResultMap.add("test01_AuthorizationServiceDiscoveryConstructor_36", opTosUri.isNone())
    }
}