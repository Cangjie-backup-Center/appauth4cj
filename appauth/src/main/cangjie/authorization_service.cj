/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth

import ohos.ability.UIAbilityContext
import ohos.net.http.createHttp
import ohos.hilog.Hilog
import std.collection.HashMap
import ohos.net.http.*

public class AuthorizationService {

    public AuthorizationService() {}

    public func performTokenRequest(request: TokenRequest, callback: (?TokenResponse, ?AuthorizationException) -> Bool) {
        performTokenRequest(request, NoClientAuthentication.INSTANCE, callback)
    }

    public func performTokenRequest(request: TokenRequest, clientAuthentication: ClientAuthentication, callback: (?TokenResponse, ?AuthorizationException) -> Bool) {
        TokenRequestTask(request, clientAuthentication, callback, true).executeAsync()
    }
}

class TokenRequestTask {
    private var mRequest: TokenRequest
    private var mClientAuthentication: ClientAuthentication
    private var mCallback: (?TokenResponse, ?AuthorizationException) -> Bool
    private var mSkipIssuerHttpsCheck: Bool

    init(
        request: TokenRequest,
        clientAuthentication: ClientAuthentication,
        callback: (?TokenResponse, ?AuthorizationException) -> Bool,
        skipIssuerHttpsCheck: Bool
    ) {
        mRequest = request
        mClientAuthentication = clientAuthentication
        mCallback = callback
        mSkipIssuerHttpsCheck = skipIssuerHttpsCheck
    }

    // 异步请求
    func executeAsync(): Unit {
        // 组合请求参数，发起令牌请求
        // 接收到返回值，分析处理后，通过callback方法返回给主线程
        let httpRequest = createHttp()

        // 用于订阅HTTP响应头，此接口会比request请求先返回
        httpRequest.onHeadersReceive({header: HashMap<String, String> =>
            Hilog.error(0, "test", "header: ${header}")
        })

        var headerMap: HashMap<String, String> = HashMap<String, String>()
        headerMap.add("Content-Type", "application/x-www-form-urlencoded")
        headerMap.add("Accept", "application/json")
        headerMap.add(all: mClientAuthentication.getRequestHeaders(mRequest.clientId))

        var parameters = mRequest.getRequestParameters()
        var clientAuthParams = mClientAuthentication.getRequestParameters(mRequest.clientId)
        parameters.add(all: clientAuthParams)
        var queryData: String = UriUtil.formUrlEncode(parameters)

        let option = HttpRequestOptions(
            method: RequestMethod.POST, // 默认为http.RequestMethod.GET
            extraData: HttpData.STRING_DATA(queryData), // 当使用POST请求时此字段用于传递内容
            usingCache: true, // 可选，默认为true
            header: headerMap, // 添加header字段
            readTimeout: 60000, // 可选，默认为60000ms
            connectTimeout: 60000 // 可选，默认为60000ms
        )

        // 填写HTTP请求的URL地址，可以带参数也可以不带参数。URL地址需要自定义。请求的参数可以在extraData中指定
        var requestString = mRequest.configuration.tokenEndpoint.getOrThrow().toString()
        httpRequest.request(requestString, { err, resp =>
            if (let Some(e) <- err) {
                Hilog.error(0, "test","exception: ${e.message}")
                var ex: AuthorizationException = AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_NETWORK_ERROR,
                    "Failed to complete exchange request")
                mCallback(Option<TokenResponse>.None, ex)
                return
            }
            if (let Some(r) <- resp) {
                var responseJson = JsonValue.fromStr(r.toString()).asObject()
                // TODO: 确认返回值是否需要特殊处理
                var response: TokenResponse = TokenResponse_Builder(mRequest).fromResponseJson(responseJson).build()
                if (response.idToken.isEmpty()) {
                    mCallback(response, Option<AuthorizationException>.None)
                    return
                } else {
                    try {
                        var idToken: IdToken = IdToken.from(response.idToken)
                        try {
                            idToken.validate(mRequest)
                            mCallback(response, Option<AuthorizationException>.None)
                            return
                        } catch (ex: AuthorizationException) {
                            mCallback(Option<TokenResponse>.None, ex)
                            return
                        }
                    } catch (e: IllegalArgumentException) {
                        var ex: AuthorizationException = AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_ID_TOKEN_PARSING_ERROR,
                            e.message)
                        mCallback(Option<TokenResponse>.None, ex)
                        return
                    }
                }
            } else {
                Hilog.error(0, "test", "resp is none")
                var ex: AuthorizationException = AuthorizationException.fromTemplate(AuthorizationException.GENERAL_ERRORS_JSON_DESERIALIZATION_ERROR,
                    "resp is none")
                mCallback(Option<TokenResponse>.None, ex)
                return
            }
            httpRequest.destroy()
        }, options: option)
    }
}