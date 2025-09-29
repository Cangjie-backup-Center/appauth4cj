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
        driver.delayMs(1500)

        driver.findComponent(On().id("state_None")).click()
        driver.delayMs(1500)
        driver.findComponent(On().id("EndSessionResponse_test1")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("EndSessionResponse_test2")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("tt")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("EndSessionRequest_test1")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("EndSessionRequest_test2")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("EndSessionRequest_test3")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("EndSessionRequest_test4")).click()
        driver.delayMs(1500)
                driver.findComponent(On().id("EndSessionRequest_test5")).click()
        driver.delayMs(1500)
                        driver.findComponent(On().id("EndSessionRequest_test6")).click()
        driver.delayMs(1500)
                        driver.findComponent(On().id("EndSessionRequest_test7")).click()
        driver.delayMs(1500)
                        driver.findComponent(On().id("EndSessionRequest_test8")).click()

        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(1500)

        // AuthorizationException -------------------------------------------------------------
        driver.findComponent(On().id("AuthorizationExceptionTest")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testGeneralExceptionCreation")).click()
        driver.delayMs(1500)
        driver.findComponent(On().id("testAuthorizationRequestErrors")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testTokenRequestErrors")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testRegistrationRequestErrors")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testJsonSerialization")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testFromOAuthTemplate")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testEqualsAndHashCode")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testToString")).click()
        driver.delayMs(1500)
                driver.findComponent(On().id("testEdgeCases")).click()
        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(1500)

        // TokenRequest -------------------------------------------------------------
        driver.findComponent(On().id("TokenRequestTest")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testTokenRequestBuilderCreation")).click()
        driver.delayMs(1500)
        driver.findComponent(On().id("testTokenRequestBuilderSetMethods")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testTokenRequestBuilderBuild")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testTokenRequestGetScopeSet")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testTokenRequestGetRequestParameters")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testTokenRequestJsonSerialization")).click()
        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(1500)

        // TokenResponse -------------------------------------------------------------
        driver.findComponent(On().id("TokenResponseTest")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testTokenResponseGetScopeSet")).click()
        driver.delayMs(1500)
        driver.findComponent(On().id("testTokenResponseJsonSerialization")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testTokenResponseBuilderSetMethods")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testTokenResponseBuilderSetMethods")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testTokenResponseBuilderBuild")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("testTokenResponseBuilderSetAdditionalParameters")).click()
        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(1500)


        // EndSessionResponse_EndSessionRequest2 -------------------------------------------------------------
        driver.findComponent(On().id("EndSessionResponse_EndSessionRequest2")).click()
        driver.delayMs(1500)

                        driver.findComponent(On().id("EndSessionRequest_test9")).click()
        driver.delayMs(1500)

                                driver.findComponent(On().id("EndSessionRequest_test10")).click()
        driver.delayMs(1500)

                                        driver.findComponent(On().id("EndSessionRequest_test11")).click()
        driver.delayMs(1500)

                                        driver.findComponent(On().id("EndSessionRequest_test12")).click()
        driver.delayMs(1500)
                                        driver.findComponent(On().id("EndSessionResponse_test13")).click()
        driver.delayMs(1500)
                                        driver.findComponent(On().id("EndSessionResponse_test14")).click()
        driver.delayMs(1500)
                                        driver.findComponent(On().id("EndSessionRequest_test15")).click()
        driver.delayMs(1500)
        driver.pressBack()
        driver.delayMs(1500)

        // AuthorizationRequestTest01 -------------------------------------------------------------
        driver.findComponent(On().id("AuthorizationRequestTest")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testBuilder_nullConfiguration")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testBuilder_emptyClientId")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testBuilder_emptyResponseType")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testBuilder_nullRedirectUri")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testClientId_fromConstructor")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testClientId_empty")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testCodeVerifier_autoGenerated")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testCodeVerifier_tooShort")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testCodeVerifier_tooLong")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testCodeVerifier_illegalChars")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testCodeVerifier_disabled")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testCodeVerifier_customized")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testCodeVerifier_withoutCodeChallenge")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testCodeVerifier_withoutCodeChallengeMethod")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testDisplay_unspecified")).click()
        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(1500)

        // AuthorizationRequestTest02 -------------------------------------------------------------
        driver.findComponent(On().id("AuthorizationRequestTest02")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testDisplay")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testDisplay_withEmptyValue")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testLoginHint_unspecified")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testLoginHint")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testLoginHint_withEmptyValue")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testPrompt_unspecified")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testPrompt")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testPrompt_empty")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testPrompt_withVarargs")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testPrompt_withNullVarargsArray")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testPrompt_withEmptyStringInVarargs")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testPrompt_withIterable")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testPrompt_withIterableContainingEmptyValue")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testUiLocales_unspecified")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testUiLocales")).click()
        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(1500)

        // AuthorizationRequestTest03 -------------------------------------------------------------
        driver.findComponent(On().id("AuthorizationRequestTest03")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testUiLocales_empty")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testUiLocales_withVarargs")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testUiLocales_withNullVarargsArray")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testUiLocales_withIterable")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testUiLocales_withIterableContainingEmptyValue")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRedirectUri_fromConstructor")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testBuilder_emptyResponseMode")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testResponseType")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testScope_empty")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testState_autoGenerated")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testNonce_autoGenerated")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testClaims_unspecified")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testClaims")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testClaimsLocales_unspecified")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testClaimsLocales")).click()
        driver.delayMs(1500)
        driver.pressBack()
        driver.delayMs(1500)

        // AuthorizationRequestTest04 -------------------------------------------------------------
        driver.findComponent(On().id("AuthorizationRequestTest04")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testClaimsLocales_empty")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testBuilder_setAdditionalParams_withBuiltInParam")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testToUri")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_clientId")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_display")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_loginHint")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_prompt")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_uiLocales")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_redirectUri")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_responseMode")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_responseType")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_scope")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_state")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_nonce")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_claims")).click()
        driver.delayMs(1500)
        driver.pressBack()
        driver.delayMs(1500)

        // AuthorizationRequestTest05 -------------------------------------------------------------
        driver.findComponent(On().id("AuthorizationRequestTest05")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_claimsLocales")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testJsonSerialize_additionalParams")).click()
        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(1500)

        // AuthorizationResponseTest -------------------------------------------------------------
        driver.findComponent(On().id("AuthorizationResponseTest01")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testBuildFromUri")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testBuild_setAdditionalParams_withBuiltInParam")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testExpiresIn")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testSerialization")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testCreateTokenExchangeRequest")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testCreateTokenExchangeRequest_failsForImplicitFlowResponse")).click()
        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(1500)

        // RegistrationRequestTest -------------------------------------------------------------
        driver.findComponent(On().id("RegistrationRequestTest")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationRequestConstants")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationRequestConstructorAndProperties")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationRequestJsonSerialization")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationRequestJsonDeserialization")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationRequestBuilderConstructor")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationRequestBuilderSetMethods")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationRequestBuilderBuild")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationRequestBuilderEdgeCases")).click()
        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(1500)

        // RegistrationResponseTest -------------------------------------------------------------
        driver.findComponent(On().id("RegistrationResponseTest")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationResponseConstructorAndProperties")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationResponseFromJson")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationResponseJsonSerialization")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationResponseJsonDeserialization")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationResponseHasClientSecretExpired")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationResponseBuilderConstructor")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationResponseBuilderSetMethods")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationResponseBuilderBuild")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationResponseBuilderFromResponseJsonString")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("testRegistrationResponseBuilderFromResponseJson")).click()
        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(1500)
    }
}
