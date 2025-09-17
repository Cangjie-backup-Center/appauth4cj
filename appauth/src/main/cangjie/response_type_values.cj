/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth

/**
 * 由[OAuth 2.0](https://tools.ietf.org/html/rfc6749)和
 * [OpenID Connect Core 1.0](http://openid.net/specs/openid-connect-core-1_0.html)
 * 规范定义的响应类型值，用于{@link AuthorizationRequest authorization}和
 * {@link RegistrationRequest dynamic client registration}请求中。
 */
public class ResponseTypeValues {
    /**
     * 用于请求授权码。
     *
     * @see "The OAuth 2.0 Authorization Framework (RFC 6749), Section 3.1.1
     * <https://tools.ietf.org/html/rfc6749#section-3.1.1>"
     */
    public static let CODE: String = "code"

    /**
     * 通过隐式授权请求访问令牌。
     *
     * @see "The OAuth 2.0 Authorization Framework (RFC 6749), Section 3.1.1
     * <https://tools.ietf.org/html/rfc6749#section-3.1.1>"
     */
    public static let TOKEN: String = "token"

    /**
     * 用于请求OpenID Connect ID令牌。
     *
     * @see "The OAuth 2.0 Authorization Framework (RFC 6749), Section 3.1.1
     * <https://tools.ietf.org/html/rfc6749#section-3.1.1>"
     */
    public static let ID_TOKEN: String = "id_token"

    private init() {}
}