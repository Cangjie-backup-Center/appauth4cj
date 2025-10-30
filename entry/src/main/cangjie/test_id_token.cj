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
import ohos.system_date_time.SystemDateTime

@Entry
@Component
public class TestIdToken {
    let TEST_SUBJECT: String = "SUBJ3CT"
    let TEST_AUDIENCE: String = "AUDI3NCE"

    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_IdTokenConstants()
        test02_IdTokenConstructors()
        test03_IdTokenFrom()
        test04_IdTokenValidate()
        test05_IdTokenValidateIssuerMismatch()
        test06_IdTokenValidateNonHttpsIssuer()
        test07_IdTokenValidateExpiredToken()
        test08_IdTokenValidateNonceMismatch()
        test09_IdTokenValidateAudienceMismatch()
        test10_IdTokenValidateEdgeCases()
        test11_IdTokenAdditionalClaims()
        test12_StaticValue()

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
                        test06_IdTokenValidateNonHttpsIssuer()
                }

            Scroll() {
                Text(testResultString).id("testResultString").width(100.percent).fontSize(10)
            }
        }.width(100.percent).height(100.percent)
    }

    func test01_IdTokenConstants(): Unit {
        testResultMap.add("test01_IdTokenConstants_1", IdToken.KEY_ISSUER == "iss")
        testResultMap.add("test01_IdTokenConstants_2", IdToken.KEY_SUBJECT == "sub")
        testResultMap.add("test01_IdTokenConstants_3", IdToken.KEY_AUDIENCE == "aud")
        testResultMap.add("test01_IdTokenConstants_4", IdToken.KEY_EXPIRATION == "exp")
        testResultMap.add("test01_IdTokenConstants_5", IdToken.KEY_ISSUED_AT == "iat")
        testResultMap.add("test01_IdTokenConstants_6", IdToken.KEY_NONCE == "nonce")
        testResultMap.add("test01_IdTokenConstants_7", IdToken.KEY_AUTHORIZED_PARTY == "azp")
        testResultMap.add("test01_IdTokenConstants_8", IdToken.MILLIS_PER_SECOND == 1000)
        testResultMap.add("test01_IdTokenConstants_9", IdToken.TEN_MINUTES_IN_SECONDS == 600)
    }

    func test02_IdTokenConstructors(): Unit {
        var audience: Array<String> = ["client1", "client2"]
        var additionalClaims: Map<String, String> = HashMap<String, String>()
        additionalClaims.add("custom_claim", "custom_value")
        // 测试三个参数的构造函数
        var idToken1: IdToken = IdToken(
            "https://issuer.example.com",
            "subject123",
            audience,
            1234567890,
            1234567000
        )

        testResultMap.add("test02_IdTokenConstructors_1", idToken1.issuer == "https://issuer.example.com")
        testResultMap.add("test02_IdTokenConstructors_2", idToken1.subject == "subject123")
        testResultMap.add("test02_IdTokenConstructors_3", idToken1.audience.size == 2)
        testResultMap.add("test02_IdTokenConstructors_4", idToken1.audience.contains("client1"))
        testResultMap.add("test02_IdTokenConstructors_5", idToken1.audience.contains("client2"))
        testResultMap.add("test02_IdTokenConstructors_6", idToken1.expiration == 1234567890)
        testResultMap.add("test02_IdTokenConstructors_7", idToken1.issuedAt == 1234567000)
        testResultMap.add("test02_IdTokenConstructors_8", idToken1.nonce == "")
        testResultMap.add("test02_IdTokenConstructors_9", idToken1.authorizedParty == "")
        testResultMap.add("test02_IdTokenConstructors_10", idToken1.additionalClaims.size == 0)

        // 测试五个参数的构造函数
        var idToken2: IdToken = IdToken(
            "https://issuer.example.com",
            "subject123",
            audience,
            1234567890,
            1234567000,
            "test_nonce",
            "authorized_party"
        )

        testResultMap.add("test02_IdTokenConstructors_11", idToken2.issuer == "https://issuer.example.com")
        testResultMap.add("test02_IdTokenConstructors_12", idToken2.subject == "subject123")
        testResultMap.add("test02_IdTokenConstructors_13", idToken2.nonce == "test_nonce")
        testResultMap.add("test02_IdTokenConstructors_14", idToken2.authorizedParty == "authorized_party")

        // 测试七个参数的构造函数
        var idToken3: IdToken = IdToken(
            "https://issuer.example.com",
            "subject123",
            audience,
            1234567890,
            1234567000,
            "test_nonce",
            "authorized_party",
            additionalClaims
        )

        testResultMap.add("test02_IdTokenConstructors_15", idToken3.additionalClaims.get("custom_claim").getOrThrow() == "custom_value")
    }

    func test03_IdTokenFrom(): Unit {
        // 构造一个简单的 JWT token (header.claims.signature)
        // header: {"alg":"HS256"}
        // claims: {"iss":"https://issuer.example.com","sub":"subject123","aud":["client1"],"exp":1234567890,"iat":1234567000}
        var validToken: String = "eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2lzc3Vlci5leGFtcGxlLmNvbSIsInN1YiI6InN1YmplY3QxMjMiLCJhdWQiOlsiY2xpZW50MSJdLCJleHAiOjEyMzQ1Njc4OTAsImlhdCI6MTIzNDU2NzAwMH0.signature"
        var idToken: IdToken = IdToken.from(validToken)

        testResultMap.add("test03_IdTokenFrom_1", idToken.issuer == "https://issuer.example.com")
        testResultMap.add("test03_IdTokenFrom_2", idToken.subject == "subject123")
        testResultMap.add("test03_IdTokenFrom_3", idToken.audience.contains("client1"))
        testResultMap.add("test03_IdTokenFrom_4", idToken.expiration == 1234567890)
        testResultMap.add("test03_IdTokenFrom_5", idToken.issuedAt == 1234567000)

        // 测试缺少部分的 token 异常
        try {
            var invalidToken: String = "invalid_token"
            var idToken2: IdToken = IdToken.from(invalidToken)
            testResultMap.add("test03_IdTokenFrom_6", false)
        } catch (e: IllegalArgumentException) {
            if (e.message.contains("ID token must have both header and claims section")) {
                testResultMap.add("test03_IdTokenFrom_6", true)
            } else {
            	testResultMap.add("test03_IdTokenFrom_6", false)
            }
        }

        // 测试缺少 claims 部分的 token 异常
        try {
            var incompleteToken: String = "header_only"
            var idToken3: IdToken = IdToken.from(incompleteToken)
            testResultMap.add("test03_IdTokenFrom_7", false)
        } catch (e: IllegalArgumentException) {
            if (e.message.contains("ID token must have both header and claims section")) {
                testResultMap.add("test03_IdTokenFrom_7", true)
            } else {
            	testResultMap.add("test03_IdTokenFrom_7", false)
            }
        }
    }

    func test04_IdTokenValidate(): Unit {
        var audience: Array<String> = ["test_client_id"]
        var idToken: IdToken = IdToken(
            "https://issuer.example.com",
            "subject123",
            audience,
            SystemDateTime.getTime() / 1000 + 3600, // 1小时后过期
            SystemDateTime.getTime() / 1000, // 现在
            "test_nonce",
            "test_client_id"
        )
        var tokenRequest: TokenRequest = createMockTokenRequest("test_client_id", "test_nonce", GrantTypeValues.AUTHORIZATION_CODE)

        try {
            idToken.validate(tokenRequest)
            testResultMap.add("test04_IdTokenValidate", true)
        } catch (e: AuthorizationException) {
            testResultMap.add("test04_IdTokenValidate", false)
        }
    }

    func test05_IdTokenValidateIssuerMismatch(): Unit {
        var audience: Array<String> = ["test_client_id"]
        // 使用不匹配的 issuer
        var idToken: IdToken = IdToken(
            "https://dev-frkthfphnj7l171p.us.auth0.com/",
            "subject123",
            audience,
            SystemDateTime.getTime() / 1000 + 3600,
            SystemDateTime.getTime() / 1000,
            "test_nonce",
            "test_client_id"
        )

        // 模拟带有 discoveryDoc 的配置，设置期望的 issuer
        // 这里需要模拟完整的 discoveryDoc 和配置
        var tokenRequest: TokenRequest = TestValues.getTestTokenRequestForIDToken(false)

        try {
            idToken.validate(tokenRequest, true)
            testResultMap.add("test05_IdTokenValidateIssuerMismatch", true)
        } catch (e: AuthorizationException) {
            testResultMap.add("test05_IdTokenValidateIssuerMismatch", false)
        }
    }

    func test06_IdTokenValidateNonHttpsIssuer(): Unit {
        var audience: Array<String> = ["test_client_id"]
        // 使用非 HTTPS 的 issuer
        var idToken: IdToken = IdToken(
            "http://dev-frkthfphnj7l171p.us.auth0.com/",
            "subject123",
            audience,
            SystemDateTime.getTime() / 1000 + 3600,
            SystemDateTime.getTime() / 1000,
            "test_nonce",
            "test_client_id"
        )
        var tokenRequest: TokenRequest = TestValues.getTestTokenRequestForIDToken(true)
        // 测试跳过 HTTPS 检查
        try {
            idToken.validate(tokenRequest, true) // 跳过 HTTPS 检查
            testResultMap.add("test06_IdTokenValidateNonHttpsIssuer_1", true)
        } catch (e: AuthorizationException) {
            testResultMap.add("test06_IdTokenValidateNonHttpsIssuer_1", false)
        }
        try {
            idToken.validate(tokenRequest, false) // HTTPS 检查
            testResultMap.add("test06_IdTokenValidateNonHttpsIssuer_2", false)
        } catch (e: AuthorizationException) {
            if (e.error.contains("Issuer must be an https URL")) {
                testResultMap.add("test06_IdTokenValidateNonHttpsIssuer_2", true)
            } else {
            	testResultMap.add("test06_IdTokenValidateNonHttpsIssuer", false)
            }
        }
    }

    func test07_IdTokenValidateExpiredToken(): Unit {
        var audience: Array<String> = ["test_client_id"]
        // 使用已过期的 token
        var idToken: IdToken = IdToken(
            "https://issuer.example.com",
            "subject123",
            audience,
            SystemDateTime.getTime() / 1000 - 3600, // 1小时前过期
            SystemDateTime.getTime() / 1000 - 7200,
            "test_nonce",
            "test_client_id"
        )
        var tokenRequest: TokenRequest = createMockTokenRequest("test_client_id", "test_nonce",
            GrantTypeValues.AUTHORIZATION_CODE)
        try {
            idToken.validate(tokenRequest)
            testResultMap.add("test07_IdTokenValidateExpiredToken", false)
        } catch (e: AuthorizationException) {
            if (e.error.contains("ID Token expired")) {
                testResultMap.add("test07_IdTokenValidateExpiredToken", true)
            } else {
            	testResultMap.add("test07_IdTokenValidateExpiredToken", false)
            }
        }
    }

    func test08_IdTokenValidateNonceMismatch(): Unit {
        var audience: Array<String> = ["test_client_id"]
        // 使用不匹配的 nonce
        var idToken: IdToken = IdToken(
            "https://issuer.example.com",
            "subject123",
            audience,
            SystemDateTime.getTime() / 1000 + 3600,
            SystemDateTime.getTime() / 1000,
            "wrong_nonce",
            "test_client_id"
        )
        var tokenRequest: TokenRequest = createMockTokenRequest("test_client_id", "correct_nonce", GrantTypeValues.AUTHORIZATION_CODE)
        try {
            idToken.validate(tokenRequest)
            testResultMap.add("test08_IdTokenValidateNonceMismatch", false)
        } catch (e: AuthorizationException) {
            if (e.error.contains("Nonce mismatch")) {
                testResultMap.add("test08_IdTokenValidateNonceMismatch", true)
            } else {
            	testResultMap.add("test08_IdTokenValidateNonceMismatch", false)
            }
        }
    }

    func test09_IdTokenValidateAudienceMismatch(): Unit {
        var audience: Array<String> = ["different_client"]
        // 使用不匹配的 audience 和 authorizedParty
        var idToken: IdToken = IdToken(
            "https://issuer.example.com",
            "subject123",
            audience,
            SystemDateTime.getTime() / 1000 + 3600,
            SystemDateTime.getTime() / 1000,
            "test_nonce",
            "different_client"
        )
        var tokenRequest: TokenRequest = createMockTokenRequest("test_client_id", "test_nonce", GrantTypeValues.AUTHORIZATION_CODE)
        try {
            idToken.validate(tokenRequest)
            testResultMap.add("test09_IdTokenValidateAudienceMismatch", false)
        } catch (e: AuthorizationException) {
            if (e.error.contains("Audience mismatch")) {
                testResultMap.add("test09_IdTokenValidateAudienceMismatch", true)
            } else {
            	testResultMap.add("test09_IdTokenValidateAudienceMismatch", false)
            }
        }
    }

    func test10_IdTokenValidateEdgeCases(): Unit {
        var audience: Array<String> = ["test_client_id"]
        var idToken: IdToken = IdToken(
            "https://issuer.example.com",
            "subject123",
            audience,
            SystemDateTime.getTime() / 1000 + 3600,
            SystemDateTime.getTime() / 1000 - 700, // 11 分钟前
            "test_nonce",
            "test_client_id"
        )
        var tokenRequest: TokenRequest = createMockTokenRequest("test_client_id", "test_nonce", GrantTypeValues.AUTHORIZATION_CODE)

        try {
            idToken.validate(tokenRequest)
            testResultMap.add("test10_IdTokenValidateEdgeCases", false)
        } catch (e: AuthorizationException) {
            if (e.error.contains("Issued at time is more than 10 minutes before or after the current time")) {
                testResultMap.add("test10_IdTokenValidateEdgeCases", true)
            } else {
            	testResultMap.add("test10_IdTokenValidateEdgeCases", false)
            }
        }
    }

    func test11_IdTokenAdditionalClaims(): Unit {
        var audience: Array<String> = ["test_client_id"]
        var additionalClaims: Map<String, String> = HashMap<String, String>()
        additionalClaims.add("email", "user@example.com")
        additionalClaims.add("name", "Test User")
        var idToken: IdToken = IdToken(
            "https://issuer.example.com",
            "subject123",
            audience,
            SystemDateTime.getTime() / 1000 + 3600,
            SystemDateTime.getTime() / 1000,
            "test_nonce",
            "test_client_id",
            additionalClaims
        )

        testResultMap.add("test11_IdTokenAdditionalClaims_1", idToken.additionalClaims.size == 2)
        testResultMap.add("test11_IdTokenAdditionalClaims_2", idToken.additionalClaims.get("email").getOrThrow() == "user@example.com")
        testResultMap.add("test11_IdTokenAdditionalClaims_3", idToken.additionalClaims.get("name").getOrThrow() == "Test User")
    }

    func test12_StaticValue(): Unit {
        testResultMap.add("test12_StaticValue_1", GrantTypeValues.IMPLICIT == "implicit")
        testResultMap.add("test12_StaticValue_2", GrantTypeValues.AUTHORIZATION_CODE == "authorization_code")
        testResultMap.add("test12_StaticValue_3", GrantTypeValues.REFRESH_TOKEN == "refresh_token")
        testResultMap.add("test12_StaticValue_4", ResponseTypeValues.CODE == "code")
        testResultMap.add("test12_StaticValue_5", ResponseTypeValues.TOKEN == "token")
        testResultMap.add("test12_StaticValue_6", ResponseTypeValues.ID_TOKEN == "id_token")
    }

    private func createMockTokenRequest(clientId: String, nonce: String, grantType: String): TokenRequest {
        var configuration: AuthorizationServiceConfiguration = createMockAuthorizationServiceConfiguration()
        var additionalParameters: Map<String, String> = HashMap<String, String>()
        var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(configuration, clientId)
        builderAuthCode
            .setGrantType(grantType)
            .setAuthorizationCode("123")
            .setRedirectUri(Uri_Builder().setScheme("123").decodedAuthority("222").build())
            .setScope("123")
            .setRefreshToken("111")
            .setCodeVerifier("test_code_verifier11111_11111_11111_11111_11111_11111")
            .setAdditionalParameters(additionalParameters)
            .setNonce(nonce)
        var tokenRequest: TokenRequest = builderAuthCode.build()
        return tokenRequest
    }

    private func createMockAuthorizationServiceConfiguration(): AuthorizationServiceConfiguration {
        var authUri: AuthUri = Uri_Builder()
            .setScheme("https")
            .decodedAuthority("auth.example.com")
            .build()
        var tokenUri: AuthUri = Uri_Builder()
            .setScheme("https")
            .decodedAuthority("token.example.com")
            .build()
        return AuthorizationServiceConfiguration(authUri, tokenUri)
    }
    
    private func getDiscoveryDocJsonWithIssuer(issuer: String): String {
    	return TestValues.getTestDiscoveryDocument(
            issuer,
            TestValues.TEST_AUTHORIZATION_ENDPOINT,
            TestValues.TEST_TOKEN_ENDPOINT,
            TestValues.TEST_USERINFO_ENDPOINT,
            TestValues.TEST_REGISTRATION_ENDPOINT,
            TestValues.TEST_END_SESSION_ENDPOINT,
            TestValues.TEST_JWKS_URI,
            TestValues.TEST_RESPONSE_TYPES_SUPPORTED_ARRAY,
            TestValues.TEST_SUBJECT_TYPES_SUPPORTED_ARRAY,
            TestValues.TEST_ID_TOKEN_SIGNING_ALG_VALUES_ARRAY,
            TestValues.TEST_SCOPES_SUPPORTED_ARRAY,
            TestValues.TEST_TOKEN_ENDPOINT_AUTH_METHODS_ARRAY,
            TestValues.TEST_CLAIMS_SUPPORTED_ARRAY
    	)
    }

    private func getUnsignedIdToken(
        issuer: String,
        subject: String,
        audience: Array<String>,
        expiration: Int64,
        issuedAt: Int64,
        nonce: String
    ): String {
        var header = JsonObject()
        JsonUtil.put(header, "typ", "JWT")
        var claims = JsonObject()
        JsonUtil.putIfNotNull(claims, "iss", issuer)
        JsonUtil.putIfNotNull(claims, "sub", subject)
        JsonUtil.putIfNotNull(claims, "aud", audience)
        JsonUtil.putIfNotNull(claims, "exp", "${expiration}")
        JsonUtil.putIfNotNull(claims, "iat", "${issuedAt}")
        JsonUtil.putIfNotNull(claims, "nonce", nonce)

        var encodedHeader = URLEncoder.encode(header.toString())
        var encodedClaims = URLEncoder.encode(claims.toString())

        return "${encodedHeader}.${encodedClaims}"
    }
}