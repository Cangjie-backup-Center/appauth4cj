package ohos_app_cangjie_entry_test.LLT

import std.unittest.*
import std.unittest.common.*
import std.unittest.testmacro.*
import ohos.ui_test.*
import appauth.*
@Test
class TestExample {
    @TestCase
    func testLevel0(): Unit {
        let driver = Driver.create()
        // EndSessionResponse_EndSessionRequest -------------------------------------------------------------
        driver.findComponent(On().id("EndSessionResponse_EndSessionRequest")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("state_None")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("EndSessionResponse_test1")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("EndSessionResponse_test2")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("tt")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("EndSessionRequest_test1")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("EndSessionRequest_test2")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("EndSessionRequest_test3")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("EndSessionRequest_test4")).click()
        driver.delayMs(800)
                driver.findComponent(On().id("EndSessionRequest_test5")).click()
        driver.delayMs(800)
                        driver.findComponent(On().id("EndSessionRequest_test6")).click()
        driver.delayMs(800)
                        driver.findComponent(On().id("EndSessionRequest_test7")).click()
        driver.delayMs(800)
                        driver.findComponent(On().id("EndSessionRequest_test8")).click()

        driver.delayMs(800)

        driver.pressBack()
        driver.delayMs(800)

        // AuthorizationException -------------------------------------------------------------
        driver.findComponent(On().id("AuthorizationExceptionTest")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testGeneralExceptionCreation")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testAuthorizationRequestErrors")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testTokenRequestErrors")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testRegistrationRequestErrors")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testJsonSerialization")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testFromOAuthTemplate")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testEqualsAndHashCode")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testToString")).click()
        driver.delayMs(800)
                driver.findComponent(On().id("testEdgeCases")).click()
        driver.delayMs(800)

        driver.pressBack()
        driver.delayMs(800)

        // TokenRequest -------------------------------------------------------------
        driver.findComponent(On().id("TokenRequestTest")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testTokenRequestBuilderCreation")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testTokenRequestBuilderSetMethods")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testTokenRequestBuilderBuild")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testTokenRequestGetScopeSet")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testTokenRequestGetRequestParameters")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testTokenRequestJsonSerialization")).click()
        driver.delayMs(800)

        driver.pressBack()
        driver.delayMs(800)

        // TokenResponse -------------------------------------------------------------
        driver.findComponent(On().id("TokenResponseTest")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testTokenResponseGetScopeSet")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testTokenResponseJsonSerialization")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testTokenResponseBuilderSetMethods")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testTokenResponseBuilderSetMethods")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testTokenResponseBuilderBuild")).click()
        driver.delayMs(800)

                driver.findComponent(On().id("testTokenResponseBuilderSetAdditionalParameters")).click()
        driver.delayMs(800)

        driver.pressBack()
        driver.delayMs(800)


        // EndSessionResponse_EndSessionRequest2 -------------------------------------------------------------
        driver.findComponent(On().id("EndSessionResponse_EndSessionRequest2")).click()
        driver.delayMs(800)

                        driver.findComponent(On().id("EndSessionRequest_test9")).click()
        driver.delayMs(800)

                                driver.findComponent(On().id("EndSessionRequest_test10")).click()
        driver.delayMs(800)

                                        driver.findComponent(On().id("EndSessionRequest_test11")).click()
        driver.delayMs(800)

                                        driver.findComponent(On().id("EndSessionRequest_test12")).click()
        driver.delayMs(800)
                                        driver.findComponent(On().id("EndSessionResponse_test13")).click()
        driver.delayMs(800)
                                        driver.findComponent(On().id("EndSessionResponse_test14")).click()
        driver.delayMs(800)
                                        driver.findComponent(On().id("EndSessionRequest_test15")).click()
        driver.delayMs(800)
        driver.pressBack()
        driver.delayMs(800)

        // AuthorizationRequestTest01 -------------------------------------------------------------
        driver.findComponent(On().id("AuthorizationRequestTest01")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testBuilder_nullConfiguration")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testBuilder_emptyClientId")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testBuilder_emptyResponseType")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testBuilder_nullRedirectUri")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testClientId_fromConstructor")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testClientId_empty")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCodeVerifier_autoGenerated")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCodeVerifier_tooShort")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCodeVerifier_tooLong")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCodeVerifier_illegalChars")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCodeVerifier_disabled")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCodeVerifier_customized")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCodeVerifier_withoutCodeChallenge")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCodeVerifier_withoutCodeChallengeMethod")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testDisplay_unspecified")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testDisplay")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testDisplay_withEmptyValue")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testLoginHint_unspecified")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testLoginHint")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testLoginHint_withEmptyValue")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPrompt_unspecified")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPrompt")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPrompt_empty")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPrompt_withVarargs")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPrompt_withNullVarargsArray")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPrompt_withEmptyStringInVarargs")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPrompt_withIterable")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPrompt_withIterableContainingEmptyValue")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUiLocales_unspecified")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUiLocales")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_claimsLocales")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_additionalParams")).click()
        driver.delayMs(800)

        driver.pressBack()
        driver.delayMs(800)

        // AuthorizationRequestTest02 -------------------------------------------------------------
        driver.findComponent(On().id("AuthorizationRequestTest02")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUiLocales_empty")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUiLocales_withVarargs")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUiLocales_withNullVarargsArray")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUiLocales_withIterable")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUiLocales_withIterableContainingEmptyValue")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRedirectUri_fromConstructor")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testBuilder_emptyResponseMode")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testResponseType")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testScope_empty")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testState_autoGenerated")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testNonce_autoGenerated")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testClaims_unspecified")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testClaims")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testClaimsLocales_unspecified")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testClaimsLocales")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testClaimsLocales_empty")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testBuilder_setAdditionalParams_withBuiltInParam")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testToUri")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_clientId")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_display")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_loginHint")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_prompt")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_uiLocales")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_redirectUri")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_responseMode")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_responseType")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_scope")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_state")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_nonce")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialize_claims")).click()
        driver.delayMs(800)

        driver.pressBack()
        driver.delayMs(800)

        // AuthorizationResponseTest -------------------------------------------------------------
        driver.findComponent(On().id("AuthorizationResponseTest01")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testBuildFromUri")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testBuild_setAdditionalParams_withBuiltInParam")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testExpiresIn")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testSerialization")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCreateTokenExchangeRequest")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCreateTokenExchangeRequest_failsForImplicitFlowResponse")).click()
        driver.delayMs(800)

        driver.pressBack()
        driver.delayMs(800)

        // RegistrationRequestTest -------------------------------------------------------------
        driver.findComponent(On().id("RegistrationRequestTest")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationRequestConstants")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationRequestConstructorAndProperties")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationRequestJsonSerialization")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationRequestJsonDeserialization")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationRequestBuilderConstructor")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationRequestBuilderSetMethods")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationRequestBuilderBuild")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationRequestBuilderEdgeCases")).click()
        driver.delayMs(800)

        driver.pressBack()
        driver.delayMs(800)

        // RegistrationResponseTest -------------------------------------------------------------
        driver.findComponent(On().id("RegistrationResponseTest")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationResponseConstructorAndProperties")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationResponseFromJson")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationResponseJsonSerialization")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationResponseJsonDeserialization")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationResponseHasClientSecretExpired")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationResponseBuilderConstructor")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationResponseBuilderSetMethods")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationResponseBuilderBuild")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationResponseBuilderFromResponseJsonString")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testRegistrationResponseBuilderFromResponseJson")).click()
        driver.delayMs(800)

        driver.pressBack()
        driver.delayMs(800)

        // AuthStateTest01 -------------------------------------------------------------
        driver.findComponent(On().id("AuthStateTest01")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testInitialServiceConfig")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testInitialState")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testInitialState_fromAuthorizationResponse")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testInitialState_fromAuthorizationException")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testInitialState_fromAuthorizationResponse_withModifiedScope")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testInitialState_fromAuthorizationResponseAndTokenResponse")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testInitialState_fromRegistrationResponse")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testConstructor_withAuthResponseAndException")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUpdate_authResponseWithException_authErrorType")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUpdate_authResponseWithException_ignoredErrorType")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUpdate_tokenResponseWithException_tokenErrorType")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUpdate_tokenResponseWithException_ignoredErrorType")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUpdate_withAuthResponseAndException")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testUpdate_withTokenResponseAndException")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testGetAccessToken_fromAuthResponse")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testGetAccessToken_fromTokenResponse")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testGetIdToken_fromAuthResponse")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testGetIdToken_fromTokenResponse")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCreateTokenRefreshRequest")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testGetNeedsTokenRefresh")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testSetNeedsTokenRefresh")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPerformActionWithFreshTokens")).click()
        driver.delayMs(800)

//        driver.findComponent(On().id("testPerformActionWithFreshTokens_afterTokenExpiration")).click()
//        driver.delayMs(800)

//        driver.findComponent(On().id("testPerformActionWithFreshToken_afterTokenExpiration_multipleActions")).click()
//        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialization")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialization_doesNotChange")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testJsonSerialization_withException")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testHasClientSecretExpired")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCreateRequiredClientAuthentication_withoutClientCredentials")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCreateRequiredClientAuthentication_withoutTokenEndpointAuthMethod")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodNone")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodBasic")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCreateRequiredClientAuthentication_withTokenEndpointAuthMethodPost")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testCreateRequiredClientAuthentication_withUnknownTokenEndpointAuthMethod")).click()
        driver.delayMs(800)

        driver.pressBack()
        driver.delayMs(800)

        // AuthorizationServiceConfigurationTest -------------------------------------------------------------
        driver.findComponent(On().id("AuthorizationServiceConfigurationTest")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testAuthorizationServiceConfigurationConstructors")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testAuthorizationServiceConfigurationWithDiscoveryDoc")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testAuthorizationServiceConfigurationToJson")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testAuthorizationServiceConfigurationFromJson")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testAuthorizationServiceConfigurationExceptions")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("AuthorizationServiceDiscoveryTest")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testAuthorizationServiceDiscoveryConstructor")).click()
        driver.delayMs(800)
        driver.pressBack()
        driver.delayMs(800)

        driver.findComponent(On().id("EndSessionRequestTestBUG")).click()
        driver.delayMs(800)

        driver.pressBack()
        driver.delayMs(800)

        // UtilBase64Test01 -------------------------------------------------------------
        driver.findComponent(On().id("UtilBase64Test01")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testEncode01")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testEncode02")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testEncode03")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testEncode04")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testEncode05")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testBase64UtilsencodeUrlWithoutPadding01")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testBase64UtilsencodeUrlWithoutPadding02")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testBase64UtilsencodeUrlWithoutPadding03")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("requestTypeFor")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("getRequestParameters")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testFormUrlEncode")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testFormUrlEncode_withNull")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("parseUriIfAvailable")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("formUrlDecodeUnique")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testPair")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testAuthUri")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testHierarchicaUri")).click()
        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(800)

        // JsonUtilsTest01 -------------------------------------------------------------
        driver.findComponent(On().id("JsonUtilsTest01")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPut")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPut_JsonException")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutArray")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutArray_JsonException")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutJsonObject")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutJsonObject_nullKey")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutIfNotNullString")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutIfNotNullString_null")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutIfNotNullUri")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutIfNotNullUri_null")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutIfNotNullUri_nullKey")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutIfNotNullLong")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutIfNotNullLong_null")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutIfNotNullJson")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testPutIfNotNullJson_null")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testGetString")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testGetString_missing")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testGetStringMap")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testGetStringMap_nullKey")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testputIfNotNull_map")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testputIfNotNull_Array")).click()
        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(800)

        // UtilURLEncoderTest01 -------------------------------------------------------------
        driver.findComponent(On().id("UtilURLEncoderTest01")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testURLEncoderDecode01")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testURLEncoderDecode0102")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testURLEncoderDecode0103")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testURLEncoderDecode0104")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testURLEncoderDecode02")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testURLEncoderDecode0202")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testURLEncoderEncode01")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testURLEncoderEncode0102")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testURLEncoderEncode0103")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testURLEncoderEncode02")).click()
        driver.delayMs(800)

        driver.findComponent(On().id("testURLEncoderEncode0202")).click()
        driver.delayMs(800)



        driver.pressBack()
        driver.delayMs(800)

        // IdTokenTest -------------------------------------------------------------
        driver.findComponent(On().id("IdTokenTest")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testIdTokenConstants")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testIdTokenConstructors")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testIdTokenValidate")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testIdTokenValidateIssuerMismatch")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testIdTokenValidateNonHttpsIssuer")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testIdTokenValidateExpiredToken")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testIdTokenValidateNonceMismatch")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testIdTokenValidateAudienceMismatch")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testIdTokenValidateEdgeCases")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testIdTokenAdditionalClaims")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testStaticValue")).click()
        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(1500)
    }
}
