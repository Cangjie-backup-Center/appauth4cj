
package ohos_app_cangjie_entry
import appauth.AuthorizationServiceDiscovery
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonArray
import appauth.AuthorizationServiceConfiguration
import stdx.encoding.json.*
import ohos.hilog.Hilog
import appauth.UriUtil
import appauth.AuthUri
import appauth.AuthorizationRequest_Builder
import appauth.AuthorizationRequest_Scope
import appauth.ResponseTypeValues
import appauth.AuthorizationRequest
import appauth.AuthorizationResponse
import appauth.AuthorizationResponse_Builder
import appauth.TokenResponse_Builder
import appauth.TokenResponse
import appauth.RegistrationResponse_Builder
import appauth.RegistrationResponse
import appauth.RegistrationRequest_Builder
import appauth.RegistrationRequest
import std.collection.ArrayList
import appauth.TokenRequest_Builder
import appauth.GrantTypeValues
import appauth.TokenRequest

public class TestValues {

    public static let TEST_CLIENT_ID: String = "test_client_id"
    public static let TEST_STATE: String = "$TAT3"
    public static let TEST_NONCE: String = "NONC3"
    public static let TEST_APP_SCHEME: String = "com.test.app"
    public static let TEST_APP_REDIRECT_URI: AuthUri = AuthUri.parse(TEST_APP_SCHEME + ":/oidc_callback")
    public static let TEST_SCOPE: String = "openid email"
    public static let TEST_IDP_AUTH_ENDPOINT: AuthUri = AuthUri.parse("https://testidp.example.com/authorize")
    public static let TEST_IDP_TOKEN_ENDPOINT: AuthUri = AuthUri.parse("https://testidp.example.com/token")
    public static let TEST_IDP_REGISTRATION_ENDPOINT: AuthUri = AuthUri.parse("https://testidp.example.com/token")

    public static let TEST_CODE_VERIFIER: String = "0123456789_0123456789_0123456789_0123456789"
    public static let TEST_AUTH_CODE: String = "zxcvbnmjk"
    public static let TEST_ACCESS_TOKEN: String = "aaabbbccc"
    public static let TEST_ACCESS_TOKEN_EXPIRATION_TIME: Int64 = 120000 // two minutes
    public static let TEST_ISSUER: String = "https://test.issuer"
    public static let TEST_ID_TOKEN: String = "token"
//    public static let TEST_ID_TOKEN: String = IdTokenTest.getUnsignedIdToken(
//        TEST_ISSUER,
//        TEST_SUBJECT,
//        TEST_CLIENT_ID,
//        null
//    )


    public static let TEST_REFRESH_TOKEN: String = "asdfghjkl"

    public static let TEST_CLIENT_SECRET_EXPIRES_AT: Int64 = 78
    public static let TEST_CLIENT_SECRET: String = "test_client_secret"

    public static let TEST_EMAIL_ADDRESS: String = "test@example.com"

    public static let TEST_AUTHORIZATION_ENDPOINT: String = "http://test.openid.com/o/oauth/auth"
    public static let TEST_TOKEN_ENDPOINT: String = "http://test.openid.com/o/oauth/token"
    public static let TEST_USERINFO_ENDPOINT: String = "http://test.openid.com/o/oauth/userinfo"
    public static let TEST_REGISTRATION_ENDPOINT: String = "http://test.openid.com/o/oauth/register"
    public static let TEST_END_SESSION_ENDPOINT: String = "http://test.openid.com/o/oauth/logout"
    public static let TEST_JWKS_URI: String = "http://test.openid.com/o/oauth/jwks"
    public static let TEST_RESPONSE_TYPES_SUPPORTED: String = "[\"code\", \"token\"]"
    public static let TEST_SUBJECT_TYPES_SUPPORTED: String = "[\"public\"]"
    public static let TEST_ID_TOKEN_SIGNING_ALG_VALUES: String = "[\"RS256\"]"
    public static let TEST_SCOPES_SUPPORTED: String = "[\"openid\", \"profile\"]"
    public static let TEST_TOKEN_ENDPOINT_AUTH_METHODS: String = "[\"client_secret_post\", \"client_secret_basic\"]"
    public static let TEST_CLAIMS_SUPPORTED: String = "[\"aud\", \"exp\"]"

    public static let TEST_RESPONSE_TYPES_SUPPORTED_ARRAY: Array<String> = ["code", "token"]
    public static let TEST_SUBJECT_TYPES_SUPPORTED_ARRAY: Array<String> = ["public"]
    public static let TEST_ID_TOKEN_SIGNING_ALG_VALUES_ARRAY: Array<String> = ["RS256"]
    public static let TEST_SCOPES_SUPPORTED_ARRAY: Array<String> = ["openid", "profile"]
    public static let TEST_TOKEN_ENDPOINT_AUTH_METHODS_ARRAY: Array<String> = ["client_secret_post", "client_secret_basic"]
    public static let TEST_CLAIMS_SUPPORTED_ARRAY: Array<String> = ["aud", "exp"]

    private static var configuration: ?AuthorizationServiceConfiguration = Option<AuthorizationServiceConfiguration>.None

    public static func toJson(strings: Array<String>): String {
        var jsonArray = JsonArray()
        for (s in strings) {
        	jsonArray.add(JsonValue.fromStr(s))
        }
        return jsonArray.toString()
    }

    public static let TEST_JSON: String = "{\n"
            + " \"issuer\": \"" + TEST_ISSUER + "\",\n"
            + " \"authorization_endpoint\": \"" + TEST_AUTHORIZATION_ENDPOINT + "\",\n"
            + " \"token_endpoint\": \"" + TEST_TOKEN_ENDPOINT + "\",\n"
            + " \"userinfo_endpoint\": \"" + TEST_USERINFO_ENDPOINT + "\",\n"
            + " \"end_session_endpoint\": \"" + TEST_END_SESSION_ENDPOINT + "\",\n"
            + " \"registration_endpoint\": \"" + TEST_REGISTRATION_ENDPOINT + "\",\n"
            + " \"jwks_uri\": \"" + TEST_JWKS_URI + "\",\n"
            + " \"response_types_supported\": " + TEST_RESPONSE_TYPES_SUPPORTED + ",\n"
            + " \"subject_types_supported\": " + TEST_SUBJECT_TYPES_SUPPORTED + ",\n"
            + " \"service_documentation\": " + TEST_SUBJECT_TYPES_SUPPORTED + ",\n"
            + " \"id_token_signing_alg_values_supported\": "
            + TEST_ID_TOKEN_SIGNING_ALG_VALUES + ",\n"
            + " \"scopes_supported\": " + TEST_SCOPES_SUPPORTED + ",\n"
            + " \"token_endpoint_auth_methods_supported\": "
            + TEST_TOKEN_ENDPOINT_AUTH_METHODS + ",\n"
            + " \"claims_supported\": " + TEST_CLAIMS_SUPPORTED + "\n"
            + "}"

    public static func getTestDiscoveryDocument(
        issuer: String,
        authorizationEndpoint: String,
        tokenEndpoint: String,
        userInfoEndpoint: String,
        registrationEndpoint: String,
        endSessionEndpoint: String,
        jwksUri: String,
        responseTypesSupported: Array<String>,
        subjectTypesSupported: Array<String>,
        idTokenSigningAlgValues: Array<String>,
        scopesSupported: Array<String>,
        tokenEndpointAuthMethods: Array<String>,
        claimsSupported: Array<String>
    ): String {
        return "{\n"
            + " \"issuer\": \"" + issuer + "\",\n"
            + " \"authorization_endpoint\": \"" + authorizationEndpoint + "\",\n"
            + " \"token_endpoint\": \"" + tokenEndpoint + "\",\n"
            + " \"userinfo_endpoint\": \"" + userInfoEndpoint + "\",\n"
            + " \"end_session_endpoint\": \"" + endSessionEndpoint + "\",\n"
            + " \"registration_endpoint\": \"" + registrationEndpoint + "\",\n"
            + " \"jwks_uri\": \"" + jwksUri + "\",\n"
            + " \"response_types_supported\": " + toJson(responseTypesSupported) + ",\n"
            + " \"subject_types_supported\": " + toJson(subjectTypesSupported) + ",\n"
            + " \"id_token_signing_alg_values_supported\": "
            + toJson(idTokenSigningAlgValues) + ",\n"
            + " \"scopes_supported\": " + toJson(scopesSupported) + ",\n"
            + " \"token_endpoint_auth_methods_supported\": "
            + toJson(tokenEndpointAuthMethods) + ",\n"
            + " \"claims_supported\": " + toJson(claimsSupported) + "\n"
            + "}"
    }

    public static func getTestDiscoveryDocument(): AuthorizationServiceDiscovery {
        try {

            return AuthorizationServiceDiscovery(JsonValue.fromStr(TEST_JSON).asObject())
        } catch (ex: Exception) {
            throw Exception("Unable to create test authorization service discover document")
        }
    }

    public static func setConfiguration(authorizationEndpointUri: String, tokenEndpointUri: String) {
        var c = AuthorizationServiceConfiguration(AuthUri.parse(authorizationEndpointUri), AuthUri.parse(tokenEndpointUri))
    	configuration = c
    }

    public static func getTestServiceConfigFromRaw(): AuthorizationServiceConfiguration {
        getTestDiscoveryDocument()
        return configuration.getOrThrow()
    }

    public static func getTestServiceConfig(): AuthorizationServiceConfiguration {
        return AuthorizationServiceConfiguration(getTestDiscoveryDocument())
    }

    public static func getTestServiceConfig1(): AuthorizationServiceConfiguration {
        return AuthorizationServiceConfiguration(getTestDiscoveryDocument())
    }

    public static func getMinimalAuthRequestBuilder(responseType: String): AuthorizationRequest_Builder {
        return AuthorizationRequest_Builder(
                getTestServiceConfig(),
                TEST_CLIENT_ID,
                responseType,
                TEST_APP_REDIRECT_URI)
    }

    public static func getTestAuthRequestBuilder(): AuthorizationRequest_Builder {
        var tmp = [AuthorizationRequest_Scope.OPENID, AuthorizationRequest_Scope.EMAIL]
        return getMinimalAuthRequestBuilder(ResponseTypeValues.CODE)
                .setScopes(tmp)
                .setCodeVerifier(TEST_CODE_VERIFIER)
    }

//
//    public static func getTestEndSessionRequestBuilder(): EndSessionRequest.Builder {
//        return new EndSessionRequest.Builder(getTestServiceConfig())
//            .setIdTokenHint(TEST_ID_TOKEN)
//            .setPostLogoutRedirectUri(TEST_APP_REDIRECT_URI)
//    }
//
    public static func getTestAuthRequest(): AuthorizationRequest {
        return getTestAuthRequestBuilder()
//            .setNonce("nonce")
            .build()
    }
//
//    public static func getTestEndSessionRequest(): EndSessionRequest {
//        return getTestEndSessionRequestBuilder()
//            .build()
//    }
//
public static func getTestAuthResponseBuilder(): AuthorizationResponse_Builder {
        let req = getTestAuthRequest()
        return AuthorizationResponse_Builder(req)
                .setState(req.state)
                .setAuthorizationCode(TEST_AUTH_CODE)
    }

    public static func getTestAuthResponse(): AuthorizationResponse {
        return getTestAuthResponseBuilder().build()
    }

    public static func getMinimalTokenRequestBuilder(): TokenRequest_Builder {
        return TokenRequest_Builder(getTestServiceConfig(), TEST_CLIENT_ID)
    }

    public static func getTestAuthCodeExchangeRequestBuilder(): TokenRequest_Builder {
        return getMinimalTokenRequestBuilder()
                .setAuthorizationCode(TEST_AUTH_CODE)
                .setCodeVerifier(TEST_CODE_VERIFIER)
                .setGrantType(GrantTypeValues.AUTHORIZATION_CODE)
                .setRedirectUri(TEST_APP_REDIRECT_URI)
    }

    public static func getTestAuthCodeExchangeRequest(): TokenRequest {
        return getTestAuthCodeExchangeRequestBuilder().build()
    }

    public static func getTestAuthCodeExchangeResponseBuilder(): TokenResponse_Builder {
        return TokenResponse_Builder(getTestAuthCodeExchangeRequest())
                .setTokenType(TokenResponse.TOKEN_TYPE_BEARER)
                .setRefreshToken(TEST_REFRESH_TOKEN)
    }

    public static func getTestAuthCodeExchangeResponse(): TokenResponse {
        return getTestAuthCodeExchangeResponseBuilder().build()
    }

    public static func getTestRegistrationRequestBuilder(): RegistrationRequest_Builder {
        var list = ArrayList<AuthUri>()
        list.add(TEST_APP_REDIRECT_URI)
        return RegistrationRequest_Builder(getTestServiceConfig(), list)
    }

    public static func getTestRegistrationRequest(): RegistrationRequest {
        return getTestRegistrationRequestBuilder().build()
    }

    public static func getTestRegistrationResponseBuilder(): RegistrationResponse_Builder {
        return RegistrationResponse_Builder(getTestRegistrationRequest())
                .setClientId(TEST_CLIENT_ID)
    }

    public static func getTestRegistrationResponse(): RegistrationResponse {
        return getTestRegistrationResponseBuilder()
                .setClientSecret(TEST_CLIENT_SECRET)
                .setClientSecretExpiresAt(TEST_CLIENT_SECRET_EXPIRES_AT)
                .build()
    }
        public static func getTestIdTokenWithNonce(nonce: String): String {
//        return IdTokenTest.getUnsignedIdToken(
//            TEST_ISSUER,
//            TEST_SUBJECT,
//            TEST_CLIENT_ID,
//            nonce
//        )
            return ""
        }
}