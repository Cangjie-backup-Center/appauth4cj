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
            @State
    var message: String = "Hello World"

    func build() {
        Column {
            Scroll() {
                Column(2) {
                    Button("testAuthorizationServiceDiscoveryConstructor")
                        .fontSize(14)
                        .id("testAuthorizationServiceDiscoveryConstructor")
                        .onClick {
                            =>
                            var discovery: AuthorizationServiceDiscovery = TestValues.getTestDiscoveryDocument()

                        message = discovery.getIssuer()
                         discovery.getAuthorizationEndpoint()
                         discovery.getTokenEndpoint()
                         discovery.getEndSessionEndpoint()
                         discovery.getUserinfoEndpoint()
                         discovery.getJwksUri()
                         discovery.getRegistrationEndpoint()
                         discovery.getScopesSupported()
                         discovery.getResponseTypesSupportedgetResponseTypesSupported()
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
                         var s  =  MissingArgumentException("Missing")
                         s.getMissingField()
                        }
                        Text(message)
                }
            }
        }
    }

}
