/**
 * Created on 2025/10/23
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import std.collection.*
import stdx.encoding.json.*
import ohos.hilog.Hilog
import appauth.AuthorizationServiceDiscovery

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
        // TODO: 找新的判断点
        var discovery: AuthorizationServiceDiscovery = TestValues.getTestDiscoveryDocument()
//        message = discovery.getIssuer()
        discovery.getAuthorizationEndpoint()
        discovery.getTokenEndpoint()
        discovery.getEndSessionEndpoint()
        discovery.getUserinfoEndpoint()
        discovery.getJwksUri()
        discovery.getRegistrationEndpoint()
        discovery.getScopesSupported()
//        discovery.getResponseTypesSupportedgetResponseTypesSupported()
        discovery.getResponseModesSupported()
        discovery.getGrantTypesSupported()
        discovery.getAcrValuesSupported()
        discovery.getSubjectTypesSupported()
        discovery.getIdTokenSigningAlgorithmValuesSupported()
        discovery.getIdTokenEncryptionAlgorithmValuesSupported()
        discovery.getIdTokenEncryptionEncodingValuesSupported()
        discovery.getUserinfoSigningAlgorithmValuesSupported()
        discovery.getUserinfoEncryptionAlgorithmValuesSupported()
        discovery.getUserinfoEncryptionEncodingValuesSupported()
        discovery.getRequestObjectSigningAlgorithmValuesSupported()
        discovery.getRequestObjectEncryptionAlgorithmValuesSupported()
        discovery.getRequestObjectEncryptionEncodingValuesSupported()
        discovery.getTokenEndpointAuthMethodsSupported()
        discovery.getTokenEndpointAuthSigningAlgorithmValuesSupported()
        discovery.getDisplayValuesSupported()
        discovery.getClaimTypesSupported()
        discovery.getClaimsSupported()
        discovery.getServiceDocumentation()
        discovery.getClaimsLocalesSupported()
        discovery.getUiLocalesSupported()
        discovery.isClaimsParameterSupported()
        discovery.isRequestParameterSupported()
        discovery.isRequestUriParameterSupported()
        discovery.requireRequestUriRegistration()
        discovery.getOpPolicyUri()
        discovery.getOpTosUri()
//        var s  =  MissingArgumentException("Missing")
//        s.getMissingField()

//        testResultMap.add("", false)
    }
}