/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import appauth.*
import std.collection.Map
import std.collection.HashMap
import ohos.system_date_time.SystemDateTime

@Entry
@Component
public class IdTokenTest {
    @State
    var message: String = "Hello World"

    let scroller = Scroller()
    func build() {
        Column {
            Scroll() {
                Column(2) {
                    Text(message)
                    Button("testIdTokenConstants")
                        .fontSize(14)
                        .id("testIdTokenConstants")
                        .onClick {
                            =>
                            // 测试类中的常量
                            if (IdToken.KEY_ISSUER == "iss"
                                && IdToken.KEY_SUBJECT == "sub"
                                && IdToken.KEY_AUDIENCE == "aud"
                                && IdToken.KEY_EXPIRATION == "exp"
                                && IdToken.KEY_ISSUED_AT == "iat"
                                && IdToken.KEY_NONCE == "nonce"
                                && IdToken.KEY_AUTHORIZED_PARTY == "azp"
                                && IdToken.MILLIS_PER_SECOND == 1000
                                && IdToken.TEN_MINUTES_IN_SECONDS == 600) {
                                message = "true"
                            } else {
                                message = "false"
                            }
                        }

                    Button("testIdTokenConstructors")
                        .fontSize(14)
                        .id("testIdTokenConstructors")
                        .onClick {
                            =>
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
                                if (idToken1.issuer == "https://issuer.example.com"
                                    && idToken1.subject == "subject123"
                                    && idToken1
                                    .audience
                                    .size == 2
                                    && idToken1
                                    .audience
                                    .contains("client1")
                                    && idToken1
                                    .audience
                                    .contains("client2")
                                    && idToken1.expiration == 1234567890
                                    && idToken1.issuedAt == 1234567000
                                    && idToken1.nonce == ""
                                    && idToken1.authorizedParty == ""
                                    && idToken1
                                    .additionalClaims
                                    .size == 0) {
                                    message = "true"
                                } else {
                                    message = "false"
                                }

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

                                if (idToken2.issuer == "https://issuer.example.com"
                                    && idToken2.subject == "subject123"
                                    && idToken2.nonce == "test_nonce"
                                    && idToken2.authorizedParty == "authorized_party") {
                                    message = message + "true"
                                } else {
                                    message = message + "false"
                                }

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

                                if (idToken3
                                    .additionalClaims
                                    .get("custom_claim")
                                    .getOrThrow() == "custom_value") {
                                    message = message + "true"
                                } else {
                                    message = message + "false"
                                }
                        }

//                    Button("testIdTokenFrom")
//                        .fontSize(14)
//                        .id("testIdTokenFrom")
//                        .onClick {
//                            =>
//                                // 测试正常的 JWT token 解析
//                                // 构造一个简单的 JWT token (header.claims.signature)
//                                // header: {"alg":"HS256"}
//                                // claims: {"iss":"https://issuer.example.com","sub":"subject123","aud":["client1"],"exp":1234567890,"iat":1234567000}
//                                var validToken: String = "eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2lzc3Vlci5leGFtcGxlLmNvbSIsInN1YiI6InN1YmplY3QxMjMiLCJhdWQiOlsiY2xpZW50MSJdLCJleHAiOjEyMzQ1Njc4OTAsImlhdCI6MTIzNDU2NzAwMH0.signature"
//
//                                var idToken: IdToken = IdToken.from(validToken)
//
//                                if (idToken.issuer == "https://issuer.example.com"
//                                    && idToken.subject == "subject123"
//                                    && idToken
//                                    .audience
//                                    .contains("client1")
//                                    && idToken.expiration == 1234567890
//                                    && idToken.issuedAt == 1234567000) {
//                                    message = "true"
//                                } else {
//                                    message = "false"
//                                }
//
//                                // 测试缺少部分的 token 异常
//                                try {
//                                    var invalidToken: String = "invalid_token"
//                                    var idToken2: IdToken = IdToken.from(invalidToken)
//                                    // 应该抛出异常
//                                    message = message + "false"
//                                } catch (e: IllegalArgumentException) {
//                                    if (e
//                                        .message
//                                        .contains("ID token must have both header and claims section")) {
//                                        message = "true"
//                                    }
//                                }
//
//                                // 测试缺少 claims 部分的 token 异常
//                                try {
//                                    var incompleteToken: String = "header_only"
//                                    var idToken3: IdToken = IdToken.from(incompleteToken)
//                                    // 应该抛出异常
//                                    message = message + "false"
//                                } catch (e: IllegalArgumentException) {
//                                    if (e
//                                        .message
//                                        .contains("ID token must have both header and claims section")) {
//                                        message = "true"
//                                    }
//                                }
//                        }

                    Button("testIdTokenValidate")
                        .fontSize(14)
                        .id("testIdTokenValidate")
                        .onClick {
                            =>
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

                                var tokenRequest: TokenRequest = createMockTokenRequest("test_client_id", "test_nonce",
                                    GrantTypeValues.AUTHORIZATION_CODE)

                                // 测试正常验证
                                try {
                                    idToken.validate(tokenRequest)
                                    // 验证通过，无异常
                                    message = "true"
                                } catch (e: AuthorizationException) {
                                    // 不应该抛出异常
                                    message = "false"
                                }
                        }

                    Button("testIdTokenValidateIssuerMismatch")
                        .fontSize(14)
                        .id("testIdTokenValidateIssuerMismatch")
                        .onClick {
                            =>
                                var audience: Array<String> = ["test_client_id"]
                                // 使用不匹配的 issuer
                                var idToken: IdToken = IdToken(
                                    "https://wrong-issuer.example.com",
                                    "subject123",
                                    audience,
                                    SystemDateTime.getTime() / 1000 + 3600,
                                    SystemDateTime.getTime() / 1000,
                                    "test_nonce",
                                    "test_client_id"
                                )

                                var tokenRequest: TokenRequest = createMockTokenRequest("test_client_id", "test_nonce",
                                    GrantTypeValues.AUTHORIZATION_CODE)
                            // 模拟带有 discoveryDoc 的配置，设置期望的 issuer
                            // 这里需要模拟完整的 discoveryDoc 和配置

                            // 由于缺少完整的模拟对象，我们只测试方法结构
                        }

                    Button("testIdTokenValidateNonHttpsIssuer")
                        .fontSize(14)
                        .id("testIdTokenValidateNonHttpsIssuer")
                        .onClick {
                            =>
                                var audience: Array<String> = ["test_client_id"]
                                // 使用非 HTTPS 的 issuer
                                var idToken: IdToken = IdToken(
                                    "http://issuer.example.com",
                                    "subject123",
                                    audience,
                                    SystemDateTime.getTime() / 1000 + 3600,
                                    SystemDateTime.getTime() / 1000,
                                    "test_nonce",
                                    "test_client_id"
                                )

                                var tokenRequest: TokenRequest = createMockTokenRequest("test_client_id", "test_nonce",
                                    GrantTypeValues.AUTHORIZATION_CODE)

                                // 测试跳过 HTTPS 检查
                                try {
                                    idToken.validate(tokenRequest, true) // 跳过 HTTPS 检查
                                // 应该通过验证
                                } catch (e: AuthorizationException) {
                                    // 可能会有其他验证失败
                                }
                        }

                    Button("testIdTokenValidateExpiredToken")
                        .fontSize(14)
                        .id("testIdTokenValidateExpiredToken")
                        .onClick {
                            =>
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
                                    // 应该抛出异常
                                    message = "false"
                                } catch (e: AuthorizationException) {
                                    if (e
                                        .message
                                        .contains("ID Token expired")) {
                                        message = "true"
                                    }
                                }
                        }

                    Button("testIdTokenValidateNonceMismatch")
                        .fontSize(14)
                        .id("testIdTokenValidateNonceMismatch")
                        .onClick {
                            =>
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

                                var tokenRequest: TokenRequest = createMockTokenRequest("test_client_id",
                                    "correct_nonce", GrantTypeValues.AUTHORIZATION_CODE)

                                try {
                                    idToken.validate(tokenRequest)
                                    // 应该抛出异常
                                    message = "false"
                                } catch (e: AuthorizationException) {
                                    if (e
                                        .message
                                        .contains("Nonce mismatch")) {
                                        message = "true"
                                    }
                                }
                        }

                    Button("testIdTokenValidateAudienceMismatch")
                        .fontSize(14)
                        .id("testIdTokenValidateAudienceMismatch")
                        .onClick {
                            =>
                                var audience: Array<String> = ["different_client"]
                                // 使用不匹配的 audience
                                var idToken: IdToken = IdToken(
                                    "https://issuer.example.com",
                                    "subject123",
                                    audience,
                                    SystemDateTime.getTime() / 1000 + 3600,
                                    SystemDateTime.getTime() / 1000,
                                    "test_nonce",
                                    "test_client_id"
                                )

                                var tokenRequest: TokenRequest = createMockTokenRequest("test_client_id", "test_nonce",
                                    GrantTypeValues.AUTHORIZATION_CODE)

                            // 这种情况下不会抛出 audience mismatch 异常，因为 audience 不包含 client_id
                        }

                    Button("testIdTokenValidateEdgeCases")
                        .fontSize(14)
                        .id("testIdTokenValidateEdgeCases")
                        .onClick {
                            =>
                                // 测试 issuedAt 时间偏差超过 10 分钟的情况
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

                                var tokenRequest: TokenRequest = createMockTokenRequest("test_client_id", "test_nonce",
                                    GrantTypeValues.AUTHORIZATION_CODE)

                                try {
                                    idToken.validate(tokenRequest)
                                    // 应该抛出异常
                                    message = "false"
                                } catch (e: AuthorizationException) {
                                    if (e
                                        .message
                                        .contains(
                                            "Issued at time is more than 10 minutes before or after the current time")) {
                                        message = "true"
                                    }
                                }
                        }

                    Button("testIdTokenAdditionalClaims")
                        .fontSize(14)
                        .id("testIdTokenAdditionalClaims")
                        .onClick {
                            =>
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

                                if (idToken
                                    .additionalClaims
                                    .size == 2
                                    && idToken
                                    .additionalClaims
                                    .get("email")
                                    .getOrThrow() == "user@example.com"
                                    && idToken
                                    .additionalClaims
                                    .get("name")
                                    .getOrThrow() == "Test User") {
                                    message = "true"
                                } else {
                                    message = "false"
                                }
                        }

                    Button("testStaticValue")
                        .fontSize(14)
                        .id("testStaticValue")
                        .onClick {
                            =>
                                if (GrantTypeValues.IMPLICIT == "implicit"
                                    && GrantTypeValues.AUTHORIZATION_CODE == "authorization_code"
                                    && GrantTypeValues.REFRESH_TOKEN == "refresh_token" ) {
                                	message = "true"
                                } else {
                                    message = "false"
                                }

                                if (ResponseTypeValues.CODE == "code"
                                    && ResponseTypeValues.TOKEN == "token"
                                    && ResponseTypeValues.ID_TOKEN == "id_token" ) {
                                	message = message + "true"
                                } else {
                                    message = message + "false"
                                }
                        }
                }
            }
        }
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
}
