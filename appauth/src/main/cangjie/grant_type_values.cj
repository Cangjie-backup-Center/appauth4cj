/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth

/**
 * [OAuth2 spec](https://tools.ietf.org/html/rfc6749)定义的授权类型值，
 * 用于{@link AuthorizationRequest authorization}和
 * {@link RegistrationRequest dynamic client registration}请求中。
 */
public class GrantTypeValues {
    /**
     * 用于交换授权码获取一个或多个令牌的授权类型。
     *
     * @see "The OAuth 2.0 Authorization Framework (RFC 6749), Section 4.1.3
     * <https://tools.ietf.org/html/rfc6749#section-4.1.3>"
     */
    public static let AUTHORIZATION_CODE: String = "authorization_code"

    /**
     * 获取访问令牌时使用的授权类型。
     *
     * @see "The OAuth 2.0 Authorization Framework (RFC 6749), Section 4.2
     * <https://tools.ietf.org/html/rfc6749#section-4.2>"
     */
    public static let IMPLICIT: String = "implicit"

    /**
     * 用于使用刷新令牌交换新令牌的授权类型。
     *
     * @see "The OAuth 2.0 Authorization Framework (RFC 6749), Section 6
     * <https://tools.ietf.org/html/rfc6749#section-6>"
     */
    public static let REFRESH_TOKEN: String = "refresh_token"

    private init() {}
}