/**
 * Created on 2025/11/14
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog

import std.collection.*
import stdx.encoding.json.*

import appauth.*
import ohos.system_date_time.SystemDateTime

@Entry
@Component
public class BenchMarkClass {
    @State
    var message: String = "结果显示"

    var countArray: Array<Int64> = [10, 100, 1000, 10000]

    var responseString: String = '{"access_token":"eyJhbGciOiJkaXIiLCJlbmMiOiJBMjU2R0NNIiwiaXNzIjoiaHR0cHM6Ly9kZXYtZnJrdGhmcGhuajdsMTcxcC51cy5hdXRoMC5jb20vIn0..vMY-fFXro8PreoCU.c9-MICm8D2q0609Y2ifUfdJ9ncMaTZXiJIIAxmFShmpRXJ8wI-E9sh82qeL4EzAhvT6yVxPQdN-8fGJKxHiQMCaaDbpMyQdSRouv9sg4IBDS74PUiIckOOkjkHZLg75W1rLDZZF6SvoNxFK8oBoaVH8BxiGb0QrbjwsHysLOC1PlygmzVAJC8z8FbHjk5R31v9uInvQuERhDH8cKnWn5ziGFoAibYib6Wl1J4lvL6zoXXfmHdV-WnLbeKWgRkkXodJ0lUsH9mfrzLPmQoGUKzUC7S2n99Xy0BQmA-QWwdIOhC0YEjkP-eT2PBI5lOgrbOkYkXJdz-fV7PmspBfX4Db7WAg.hULnZLguAsvF8m4HsoaSRw","refresh_token":"DvEAZ0z7c9HZL5tegQ6TuWfu5rlDc6P2tOsC9122RdFdX","id_token":"eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCIsImtpZCI6IjZIa0dtVGxEblBtOU16NDNtRU4tbyJ9.eyJpc3MiOiJodHRwczovL2Rldi1mcmt0aGZwaG5qN2wxNzFwLnVzLmF1dGgwLmNvbS8iLCJhdWQiOiIxUmlUR21kWmNjT0lka25SanM5N1B2dHFpc2ttRW1sYSIsInN1YiI6ImF1dGgwfDY4ZWNlMGJlZTgzZTkyZWUxYmU1YWU4NCIsImlhdCI6MTc2MTg5NTUyNCwiZXhwIjoxNzYxOTMxNTI0LCJzaWQiOiJ1bks2M1BYU2htLTIyMzk1OGJVUlgxcUJQaWxUS2VOQSIsIm5vbmNlIjoiZi9pWlN1dFpEemp6WjBsdWdrdlNnQT09In0.rnrsn_lz23y84xxmIIcV2cd_GSinjqJVo0JQIf-cfVPckXifjvsznalFbtJFuU4o-MeQmuvRpUnWEd5JCwzavv2wR66C7CbJAt9EDImMEVAwWgEN6Zs8UatEUCpl-X46VXKGwUWhfkf1_tSfjTQK8GhA7NqdWJyeGmaG1TUuHQQ_SQLlkO_Em1VlkcnmEptuBjSz9JsDh0QKcrhY6Ku-aL7-BvKqadWlvjOSbBYapFcSGBv-Egp0uj2t8rdiZ3p59En8qy4rOkxSu1oa-6Xeh7iZWAIodz1YANXfyxD3RZopA4rcIIKzSQ8cED2EjzlLVhzhc0elfn6SaLV8grr4WA","scope":"openid offline_access","expires_in":86400,"token_type":"Bearer"}'

    func build() {
        Column {
            Text(message).width(90.percent).height(50).margin(5)

            Button("开始测试-请确认使用的是release模式")
                .fontSize(20).width(100.percent).margin(2)
                .id("testStart")
                .onClick {
                    =>
                        spawn {
        	                bench()
                        }
                }
        }.width(100.percent).height(100.percent)
    }

    func bench(): Unit {
        for (count in countArray) {
            message = "正在执行 ${count} 次循环"
        	var request = getRequest()
            let start1 = SystemDateTime.getTime(isNano: true)
            for (index in 0..count) {
            	parseToken(request)
            }
            let end1 = SystemDateTime.getTime(isNano: true)
            let sum1 = end1 - start1
            Hilog.error(666, "bench", "[a]parseTokenNoneRequest_${count}----> 总时间：${sum1} ns， 平均时间：${sum1/count} ns/op")

            let start2 = SystemDateTime.getTime(isNano: true)
            for (index in 0..count) {
            	parseToken()
            }
            let end2 = SystemDateTime.getTime(isNano: true)
            let sum2 = end2 - start2
            Hilog.error(666, "bench", "[b]parseTokenWithRequest_${count}----> 总时间：${sum2} ns， 平均时间：${sum2/count} ns/op")

            message = "${count} 次循环 执行结束"
        }
    }

    func parseToken(request: TokenRequest): Unit {
        try {
        	var responseJson = JsonValue.fromStr(responseString).asObject()
            var response: TokenResponse = TokenResponse_Builder(request).fromResponseJson(responseJson).build()
            var idToken: IdToken = IdToken.from(response.idToken)
            idToken.validate(request)
        } catch (e: AuthorizationException) {
        	Hilog.error(666, "bench", "AuthorizationException ----> ${e.error}")
        }
    }

    func parseToken(): Unit {
        var request = getRequest()
        var responseJson = JsonValue.fromStr(responseString).asObject()
        var response: TokenResponse = TokenResponse_Builder(request).fromResponseJson(responseJson).build()
        var idToken: IdToken = IdToken.from(response.idToken)
        idToken.validate(request)
    }

    func getRequest(): TokenRequest {
        var docString = ##"{"issuer":"https://dev-frkthfphnj7l171p.us.auth0.com/","authorization_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/authorize","token_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/oauth/token","device_authorization_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/oauth/device/code","userinfo_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/userinfo","mfa_challenge_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/mfa/challenge","jwks_uri":"https://dev-frkthfphnj7l171p.us.auth0.com/.well-known/jwks.json","registration_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/oidc/register","revocation_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/oauth/revoke","scopes_supported":["openid","profile","offline_access","name","given_name","family_name","nickname","email","email_verified","picture","created_at","identities","phone","address"],"response_types_supported":["code","token","id_token","code token","code id_token","token id_token","code token id_token"],"code_challenge_methods_supported":["S256","plain"],"response_modes_supported":["query","fragment","form_post"],"subject_types_supported":["public"],"token_endpoint_auth_methods_supported":["client_secret_basic","client_secret_post","private_key_jwt","tls_client_auth","self_signed_tls_client_auth"],"token_endpoint_auth_signing_alg_values_supported":["RS256","RS384","PS256"],"claims_supported":["aud","auth_time","created_at","email","email_verified","exp","family_name","given_name","iat","identities","iss","name","nickname","phone_number","picture","sub"],"request_uri_parameter_supported":false,"request_parameter_supported":true,"id_token_signing_alg_values_supported":["HS256","RS256","PS256"],"tls_client_certificate_bound_access_tokens":true,"request_object_signing_alg_values_supported":["RS256","RS384","PS256"],"backchannel_logout_supported":true,"backchannel_logout_session_supported":true,"end_session_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/oidc/logout","backchannel_authentication_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/bc-authorize","backchannel_token_delivery_modes_supported":["poll"],"global_token_revocation_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/oauth/global-token-revocation/connection/{connectionName}","global_token_revocation_endpoint_auth_methods_supported":["global-token-revocation+jwt"]}"##
        var jsonObj = JsonValue.fromStr(docString).asObject()
        var doc = AuthorizationServiceDiscovery(jsonObj)
        var configuration = AuthorizationServiceConfiguration(doc)
        var additionalParameters: HashMap<String, String> = HashMap<String, String>()
        var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(configuration, "1RiTGmdZccOIdknRjs97PvtqiskmEmla")
        builderAuthCode.setGrantType(GrantTypeValues.AUTHORIZATION_CODE)
            .setAuthorizationCode("123")
            .setRedirectUri(Uri_Builder().setScheme("123").decodedAuthority("222").build())
            .setScope("123")
            .setRefreshToken("111")
            .setCodeVerifier("test_code_verifier11111_11111_11111_11111_11111_11111")
            .setAdditionalParameters(additionalParameters)
            .setNonce("f/iZSutZDzjzZ0lugkvSgA==")
        return builderAuthCode.build()
    }
}