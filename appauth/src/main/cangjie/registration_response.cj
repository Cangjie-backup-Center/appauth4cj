/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth

import std.collection.HashSet
import std.collection.Map
import std.collection.HashMap
import stdx.encoding.json.JsonValue
import stdx.encoding.json.JsonObject
import ohos.system_date_time.SystemDateTime

public class RegistrationResponse {
    public static let MILLIS_PER_SECOND: Int64 = 1000

    static let PARAM_CLIENT_ID: String = "client_id"
    static let PARAM_CLIENT_SECRET: String = "client_secret"
    static let PARAM_CLIENT_SECRET_EXPIRES_AT: String = "client_secret_expires_at"
    static let PARAM_REGISTRATION_ACCESS_TOKEN: String = "registration_access_token"
    static let PARAM_REGISTRATION_CLIENT_URI: String = "registration_client_uri"
    static let PARAM_CLIENT_ID_ISSUED_AT: String = "client_id_issued_at"
    static let PARAM_TOKEN_ENDPOINT_AUTH_METHOD: String = "token_endpoint_auth_method"

    static let KEY_REQUEST: String = "request"
    static let KEY_ADDITIONAL_PARAMETERS: String = "additionalParameters"

    private static let PARAMS_ARRAY: Array<String> = [
            PARAM_CLIENT_ID,
            PARAM_CLIENT_SECRET,
            PARAM_CLIENT_SECRET_EXPIRES_AT,
            PARAM_REGISTRATION_ACCESS_TOKEN,
            PARAM_REGISTRATION_CLIENT_URI,
            PARAM_CLIENT_ID_ISSUED_AT,
            PARAM_TOKEN_ENDPOINT_AUTH_METHOD
        ]
    static let BUILT_IN_PARAMS: HashSet<String> = HashSet<String>(PARAMS_ARRAY)

    public let request: RegistrationRequest
    public let clientId: String
    public let clientIdIssuedAt: Int64
    public let clientSecret: String
    public let clientSecretExpiresAt: Int64
    public let registrationAccessToken: String
    public let registrationClientUri: Option<AuthUri>
    public let tokenEndpointAuthMethod: String
    public let additionalParameters: Map<String, String>

    init(
        request: RegistrationRequest,
        clientId: String,
        clientIdIssuedAt: Int64,
        clientSecret: String,
        clientSecretExpiresAt: Int64,
        registrationAccessToken: String,
        registrationClientUri: Option<AuthUri>,
        tokenEndpointAuthMethod: String,
        additionalParameters: Map<String, String>
    ) {
        this.request = request
        this.clientId = clientId
        this.clientIdIssuedAt = clientIdIssuedAt
        this.clientSecret = clientSecret
        this.clientSecretExpiresAt = clientSecretExpiresAt
        this.registrationAccessToken = registrationAccessToken
        this.registrationClientUri = registrationClientUri
        this.tokenEndpointAuthMethod = tokenEndpointAuthMethod
        this.additionalParameters = additionalParameters
    }

    public static func fromJson(request: RegistrationRequest, jsonStr: String): RegistrationResponse {
        if (jsonStr.isEmpty()) {
        	throw NoneValueException("jsonStr cannot be null or empty")
        }
        return fromJson(request, JsonValue.fromStr(jsonStr).asObject())
    }

    public static func fromJson(request: RegistrationRequest, json: JsonObject): RegistrationResponse {
        return RegistrationResponse_Builder(request)
                .fromResponseJson(json)
                .build()
    }

    public func jsonSerialize(): JsonObject {
        var json: JsonObject = JsonObject()
        JsonUtil.put(json, KEY_REQUEST, request.jsonSerialize())
        JsonUtil.put(json, PARAM_CLIENT_ID, clientId)
        JsonUtil.putIfNotNull(json, PARAM_CLIENT_ID_ISSUED_AT, clientIdIssuedAt)
        JsonUtil.putIfNotNull(json, PARAM_CLIENT_SECRET, clientSecret)
        JsonUtil.putIfNotNull(json, PARAM_CLIENT_SECRET_EXPIRES_AT, clientSecretExpiresAt)
        JsonUtil.putIfNotNull(json, PARAM_REGISTRATION_ACCESS_TOKEN, registrationAccessToken)
        JsonUtil.putIfNotNull(json, PARAM_REGISTRATION_CLIENT_URI, registrationClientUri)
        JsonUtil.putIfNotNull(json, PARAM_TOKEN_ENDPOINT_AUTH_METHOD, tokenEndpointAuthMethod)
        JsonUtil.put(json, KEY_ADDITIONAL_PARAMETERS, JsonUtil.mapToJsonObject(additionalParameters))
        return json
    }

    public func jsonSerializeString(): String {
        return jsonSerialize().toString()
    }

    public static func jsonDeserialize(json: JsonObject): RegistrationResponse {
        if (!json.containsKey(KEY_REQUEST)) {
            throw IllegalArgumentException("registration request not found in JSON");
        }
        return RegistrationResponse(
                RegistrationRequest.jsonDeserialize(json.get(KEY_REQUEST).getOrThrow().asObject()),
                JsonUtil.getString(json, PARAM_CLIENT_ID),
                JsonUtil.getInt64IfDefined(json, PARAM_CLIENT_ID_ISSUED_AT),
                JsonUtil.getStringIfDefined(json, PARAM_CLIENT_SECRET),
                JsonUtil.getInt64IfDefined(json, PARAM_CLIENT_SECRET_EXPIRES_AT),
                JsonUtil.getStringIfDefined(json, PARAM_REGISTRATION_ACCESS_TOKEN),
                JsonUtil.getUriIfDefined(json, PARAM_REGISTRATION_CLIENT_URI),
                JsonUtil.getStringIfDefined(json, PARAM_TOKEN_ENDPOINT_AUTH_METHOD),
                JsonUtil.getStringMap(json, KEY_ADDITIONAL_PARAMETERS))
    }

    public static func jsonDeserialize(jsonStr: String): RegistrationResponse {
        if (jsonStr.isEmpty()) {
        	throw NoneValueException("jsonStr cannot be null or empty")
        }
        return jsonDeserialize(JsonValue.fromStr(jsonStr).asObject())
    }

    public func hasClientSecretExpired(): Bool {
    	if (clientSecretExpiresAt < 0) {
    		return false
    	}
        if (SystemDateTime.getTime() > (clientSecretExpiresAt * MILLIS_PER_SECOND)) {
        	return false
        }
        return true
    }
}

public class RegistrationResponse_Builder {
    private var mRequest: RegistrationRequest
    private var mClientId: String = ""
    private var mClientIdIssuedAt: Int64 = -1
    private var mClientSecret: String = ""
    private var mClientSecretExpiresAt: Int64 = -1
    private var mRegistrationAccessToken: String = ""
    private var mRegistrationClientUri: Option<AuthUri> = Option<AuthUri>.None
    private var mTokenEndpointAuthMethod: String = ""
    private var mAdditionalParameters: Map<String, String> = HashMap<String, String>()
    
    public init(request: RegistrationRequest) {
        mRequest = request
    }

    public func setRequest(request: RegistrationRequest): RegistrationResponse_Builder {
        mRequest = request
        return this
    }

    public func setClientId(clientId: String): RegistrationResponse_Builder {
        if (clientId.isEmpty()) {
        	throw NoneValueException("client ID cannot be null or empty")
        }
        mClientId = clientId
        return this
    }

    public func setClientIdIssuedAt(clientIdIssuedAt: Int64): RegistrationResponse_Builder {
        mClientIdIssuedAt = clientIdIssuedAt
        return this
    }

    public func setClientSecret(clientSecret: String): RegistrationResponse_Builder {
        mClientSecret = clientSecret
        return this
    }

    public func setClientSecretExpiresAt(clientSecretExpiresAt: Int64): RegistrationResponse_Builder {
        mClientSecretExpiresAt = clientSecretExpiresAt
        return this
    }

    public func setRegistrationAccessToken(registrationAccessToken: String): RegistrationResponse_Builder {
        mRegistrationAccessToken = registrationAccessToken
        return this
    }

    public func setTokenEndpointAuthMethod(tokenEndpointAuthMethod: String): RegistrationResponse_Builder {
        mTokenEndpointAuthMethod = tokenEndpointAuthMethod
        return this
    }

    public func setRegistrationClientUri(registrationClientUri: Option<AuthUri>): RegistrationResponse_Builder {
        mRegistrationClientUri = registrationClientUri
        return this
    }

    public func setAdditionalParameters(additionalParameters: Map<String, String>): RegistrationResponse_Builder {
        mAdditionalParameters = AdditionalParamsProcessor.checkAdditionalParams(additionalParameters, RegistrationResponse.BUILT_IN_PARAMS)
        return this
    }

    public func build(): RegistrationResponse {
        return RegistrationResponse(
                    mRequest,
                    mClientId,
                    mClientIdIssuedAt,
                    mClientSecret,
                    mClientSecretExpiresAt,
                    mRegistrationAccessToken,
                    mRegistrationClientUri,
                    mTokenEndpointAuthMethod,
                    mAdditionalParameters)
    }

    public func fromResponseJsonString(jsonStr: String): RegistrationResponse_Builder {
        if (jsonStr.isEmpty()) {
        	throw NoneValueException("json cannot be null or empty")
        }
        return fromResponseJson(JsonValue.fromStr(jsonStr).asObject())
    }

    public func fromResponseJson(json: JsonObject): RegistrationResponse_Builder {
        setClientId(JsonUtil.getString(json, RegistrationResponse.PARAM_CLIENT_ID))
        setClientIdIssuedAt(JsonUtil.getInt64IfDefined(json, RegistrationResponse.PARAM_CLIENT_ID_ISSUED_AT))
        
        if (json.containsKey(RegistrationResponse.PARAM_CLIENT_SECRET)) {
        	if (!json.containsKey(RegistrationResponse.PARAM_CLIENT_SECRET_EXPIRES_AT)) {
                throw IllegalArgumentException("Missing mandatory registration field: ${RegistrationResponse.PARAM_CLIENT_SECRET_EXPIRES_AT}")
        	}
            setClientSecret(json.get(RegistrationResponse.PARAM_CLIENT_SECRET).getOrThrow().asString().getValue())
            setClientSecretExpiresAt(json.get(RegistrationResponse.PARAM_CLIENT_SECRET_EXPIRES_AT).getOrThrow().asInt().getValue())
        }
        if (json.containsKey(RegistrationResponse.PARAM_REGISTRATION_ACCESS_TOKEN) !=
            json.containsKey(RegistrationResponse.PARAM_REGISTRATION_CLIENT_URI)) {
            var missingParameter: String = if (json.containsKey(RegistrationResponse.PARAM_REGISTRATION_ACCESS_TOKEN)) {
                RegistrationResponse.PARAM_REGISTRATION_CLIENT_URI
            } else {
                RegistrationResponse.PARAM_REGISTRATION_ACCESS_TOKEN
            }
            throw IllegalArgumentException("Missing mandatory registration field: ${missingParameter}")
        }

        setRegistrationAccessToken(JsonUtil.getStringIfDefined(json, RegistrationResponse.PARAM_REGISTRATION_ACCESS_TOKEN))
        setRegistrationClientUri(JsonUtil.getUriIfDefined(json, RegistrationResponse.PARAM_REGISTRATION_CLIENT_URI))
        setTokenEndpointAuthMethod(JsonUtil.getStringIfDefined(json, RegistrationResponse.PARAM_TOKEN_ENDPOINT_AUTH_METHOD))
        setAdditionalParameters(AdditionalParamsProcessor.extractAdditionalParams(json, RegistrationResponse.BUILT_IN_PARAMS))
        return this
    }
}