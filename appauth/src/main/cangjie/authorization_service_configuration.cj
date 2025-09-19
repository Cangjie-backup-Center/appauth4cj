/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth
import stdx.encoding.json.JsonObject
import ohos.hilog.Hilog

public class AuthorizationServiceConfiguration {
    public static let WELL_KNOWN_PATH: String = ".well-known"
    public static let OPENID_CONFIGURATION_RESOURCE: String = "openid-configuration"
    private static let KEY_AUTHORIZATION_ENDPOINT: String = "authorizationEndpoint"
    private static let KEY_TOKEN_ENDPOINT: String = "tokenEndpoint"
    private static let KEY_REGISTRATION_ENDPOINT: String = "registrationEndpoint"
    private static let KEY_DISCOVERY_DOC: String = "discoveryDoc"
    private static let KEY_END_SESSION_ENPOINT: String = "endSessionEndpoint"

    private var authorizationEndpoint: ?AuthUri = Option<AuthUri>.None

    private var tokenEndpoint: ?AuthUri = Option<AuthUri>.None

    private var endSessionEndpoint: ?AuthUri = Option<AuthUri>.None

    private var registrationEndpoint: ?AuthUri = Option<AuthUri>.None

    private var discoveryDoc: ?AuthorizationServiceDiscovery = Option<AuthorizationServiceDiscovery>.None

    public init() {
    }

    public init(authorizationEndpoint: AuthUri, tokenEndpoint: AuthUri) {
        this(authorizationEndpoint, tokenEndpoint, Option<AuthUri>.None)
    }

    public init(authorizationEndpoint: AuthUri, tokenEndpoint: AuthUri, registrationEndpoint: ?AuthUri) {
        this(authorizationEndpoint, tokenEndpoint, registrationEndpoint, Option<AuthUri>.None)
    }

    public init(authorizationEndpoint: AuthUri, tokenEndpoint: AuthUri, registrationEndpoint: ?AuthUri, endSessionEndpoint: ?AuthUri) {
        this.authorizationEndpoint = authorizationEndpoint
        this.tokenEndpoint = tokenEndpoint
        this.registrationEndpoint = registrationEndpoint
        this.endSessionEndpoint = endSessionEndpoint
        this.discoveryDoc = Option<AuthorizationServiceDiscovery>.None
    }
    public init(discoveryDoc: AuthorizationServiceDiscovery) {
        this.discoveryDoc = discoveryDoc
        this.authorizationEndpoint = discoveryDoc.getAuthorizationEndpoint()
        this.tokenEndpoint = discoveryDoc.getTokenEndpoint()
        this.registrationEndpoint = discoveryDoc.getRegistrationEndpoint()
        this.endSessionEndpoint = discoveryDoc.getEndSessionEndpoint()
    }

    public func toJson(): JsonObject {
        let json = JsonObject()
        JsonUtil.put(json, KEY_AUTHORIZATION_ENDPOINT, authorizationEndpoint().toString())
        JsonUtil.put(json, KEY_TOKEN_ENDPOINT, tokenEndpoint().toString())
        if (let Some(regist) <- registrationEndpoint) {
            JsonUtil.put(json, KEY_REGISTRATION_ENDPOINT, regist.toString())
        }
        if (let Some(endpoint) <- endSessionEndpoint) {
            JsonUtil.put(json, KEY_END_SESSION_ENPOINT, endpoint.toString())
        }
        if ( let Some(doc) <- discoveryDoc) {
            JsonUtil.put(json, KEY_DISCOVERY_DOC, doc.docJson)
        }
        return json
    }

    public func toJsonString(): String {
        return toJson().toString()
    }

    public static func fromJson(json: JsonObject): AuthorizationServiceConfiguration {
        if (json.containsKey(KEY_DISCOVERY_DOC)) {
            try {
                let discoveryDoc = AuthorizationServiceDiscovery(json[KEY_DISCOVERY_DOC].asObject())
                return AuthorizationServiceConfiguration(discoveryDoc)
            } catch (ex: Exception) {
                throw Exception("发现文档中缺少必需字段")
            }
        } else {
            if (json.containsKey(KEY_AUTHORIZATION_ENDPOINT)) {
                throw Exception("缺少 authorizationEndpoint")
            }
            if (json.containsKey(KEY_TOKEN_ENDPOINT)) {
                throw Exception("缺少 tokenEndpoint")
            }
            return AuthorizationServiceConfiguration(
                JsonUtil.getUri(json, KEY_AUTHORIZATION_ENDPOINT),
                JsonUtil.getUri(json, KEY_TOKEN_ENDPOINT),
                JsonUtil.getUriIfDefined(json, KEY_REGISTRATION_ENDPOINT),
                JsonUtil.getUriIfDefined(json, KEY_END_SESSION_ENPOINT))
        }
    }

    public static func fromJson(jsonStr: String): AuthorizationServiceConfiguration{
        return AuthorizationServiceConfiguration.fromJson(JsonValue.fromStr(jsonStr).asObject())
    }
}