/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth

import std.collection.HashSet
import std.collection.ArrayList
import stdx.encoding.json.JsonObject
import std.collection.Map
import std.collection.HashMap
import stdx.encoding.json.JsonValue

public class RegistrationRequest {
    public static let APPLICATION_TYPE_NATIVE: String = "native"

    public static let PARAM_REDIRECT_URIS: String = "redirect_uris"
    public static let PARAM_RESPONSE_TYPES: String = "response_types"
    public static let PARAM_GRANT_TYPES: String = "grant_types"
    public static let PARAM_APPLICATION_TYPE: String = "application_type"
    public static let PARAM_SUBJECT_TYPE: String = "subject_type"
    public static let PARAM_JWKS_URI: String = "jwks_uri"
    public static let PARAM_JWKS: String = "jwks"
    public static let PARAM_TOKEN_ENDPOINT_AUTHENTICATION_METHOD: String = "token_endpoint_auth_method"
    private static let PARAMS_ARRAY: Array<String> = [
            PARAM_REDIRECT_URIS,
            PARAM_RESPONSE_TYPES,
            PARAM_GRANT_TYPES,
            PARAM_APPLICATION_TYPE,
            PARAM_SUBJECT_TYPE,
            PARAM_JWKS_URI,
            PARAM_JWKS,
            PARAM_TOKEN_ENDPOINT_AUTHENTICATION_METHOD
        ]
    static let BUILT_IN_PARAMS: HashSet<String> = HashSet<String>(PARAMS_ARRAY)
    static let KEY_ADDITIONAL_PARAMETERS: String = "additionalParameters"
    static let KEY_CONFIGURATION: String = "configuration"

    public static let SUBJECT_TYPE_PAIRWISE: String = "pairwise"
    public static let SUBJECT_TYPE_PUBLIC: String = "public"

    public let configuration: AuthorizationServiceConfiguration
    public let redirectUris: ArrayList<AuthUri>
    public let applicationType: String
    public let responseTypes: ArrayList<String>
    public let grantTypes: ArrayList<String>
    public let subjectType: String
    public let jwksUri: Option<AuthUri>
    public let jwks: JsonObject
    public let tokenEndpointAuthenticationMethod: String
    public let additionalParameters: Map<String, String>

    init(
        configuration: AuthorizationServiceConfiguration,
        redirectUris: ArrayList<AuthUri>,
        responseTypes: ArrayList<String>,
        grantTypes: ArrayList<String>,
        subjectType: String,
        jwksUri: Option<AuthUri>,
        jwks: JsonObject,
        tokenEndpointAuthenticationMethod: String,
        additionalParameters: Map<String, String>
    ) {
        this.configuration = configuration
        this.redirectUris = redirectUris
        this.responseTypes = responseTypes
        this.grantTypes = grantTypes
        this.subjectType = subjectType
        this.jwksUri = jwksUri
        this.jwks = jwks
        this.tokenEndpointAuthenticationMethod = tokenEndpointAuthenticationMethod
        this.additionalParameters = additionalParameters
        this.applicationType = APPLICATION_TYPE_NATIVE
    }

    public func toJsonString(): String {
    	var json: JsonObject = JsonObject()
        var keys = additionalParameters.keys()
        for (key in keys) {
        	var value = additionalParameters.get(key).getOrThrow()
            JsonUtil.put(json, key, value)
        }
        return json.toString()
    }

    public func jsonSerialize(): JsonObject {
        var json: JsonObject = jsonSerializeParams()
        JsonUtil.put(json, KEY_CONFIGURATION, configuration.toJson())
        JsonUtil.put(json, KEY_ADDITIONAL_PARAMETERS, JsonUtil.mapToJsonObject(additionalParameters))
        return json
    }

    public func jsonSerializeString(): String {
        return jsonSerialize().toString()
    }

    public func jsonSerializeParams(): JsonObject {
        var json: JsonObject = JsonObject()
        JsonUtil.put(json, PARAM_REDIRECT_URIS, JsonUtil.toJsonArray(redirectUris.toArray()))
        JsonUtil.put(json, PARAM_APPLICATION_TYPE, applicationType)
        JsonUtil.put(json, PARAM_RESPONSE_TYPES, JsonUtil.toJsonArray(responseTypes.toArray()))
        JsonUtil.put(json, PARAM_GRANT_TYPES, JsonUtil.toJsonArray(grantTypes.toArray()))
        JsonUtil.putIfNotNull(json, PARAM_SUBJECT_TYPE, subjectType)
        JsonUtil.putIfNotNull(json, PARAM_JWKS_URI, jwksUri)
        JsonUtil.putIfNotNull(json, PARAM_JWKS, jwks)
        JsonUtil.putIfNotNull(json, PARAM_TOKEN_ENDPOINT_AUTHENTICATION_METHOD,
                tokenEndpointAuthenticationMethod)
        return json
    }

    public static func jsonDeserialize(json: JsonObject) {
        return RegistrationRequest(
            AuthorizationServiceConfiguration.fromJson(json.get(KEY_CONFIGURATION).getOrThrow().toString()),
            JsonUtil.getUriList(json, PARAM_REDIRECT_URIS),
            JsonUtil.getStringListIfDefined(json, PARAM_RESPONSE_TYPES),
            JsonUtil.getStringListIfDefined(json, PARAM_GRANT_TYPES),
            JsonUtil.getStringIfDefined(json, PARAM_SUBJECT_TYPE),
            JsonUtil.getUriIfDefined(json, PARAM_JWKS_URI),
            JsonUtil.getJsonObjectIfDefined(json, PARAM_JWKS),
            JsonUtil.getStringIfDefined(json, PARAM_TOKEN_ENDPOINT_AUTHENTICATION_METHOD),
            JsonUtil.getStringMap(json, KEY_ADDITIONAL_PARAMETERS))
    }

    public static func jsonDeserialize(jsonStr: String) {
        if (jsonStr.isEmpty()) {
        	throw NoneValueException("jsonStr must not be empty or null")
        }
        return jsonDeserialize(JsonValue.fromStr(jsonStr).asObject())
    }

}

public class RegistrationRequest_Builder {
    private var mConfiguration: AuthorizationServiceConfiguration
    private var mRedirectUris: ArrayList<AuthUri>
    private var mResponseTypes: ArrayList<String> = ArrayList<String>()
    private var mGrantTypes: ArrayList<String> = ArrayList<String>()
    private var mSubjectType: String = ""
    private var mJwksUri: Option<AuthUri> = Option<AuthUri>.None
    private var mJwks: JsonObject = JsonObject()
    private var mTokenEndpointAuthenticationMethod: String = ""
    private var mAdditionalParameters: Map<String, String> = HashMap<String, String>()
    
    public init(configuration: AuthorizationServiceConfiguration, redirectUri: ArrayList<AuthUri>) {
    	mConfiguration = configuration
        if (redirectUri.isEmpty()) {
        	throw NoneValueException("redirectUriValues cannot be null")
        }
        mRedirectUris = redirectUri
    }

    public func setConfiguration(configuration: AuthorizationServiceConfiguration): RegistrationRequest_Builder {
        mConfiguration = configuration
        return this
    }

    public func name(redirectUri: ArrayList<AuthUri>): RegistrationRequest_Builder {
        if (redirectUri.isEmpty()) {
        	throw NoneValueException("redirectUriValues cannot be null")
        }
        mRedirectUris = redirectUri
        return this
    }

    public func setResponseTypeValues(responseTypeValues: ArrayList<String>): RegistrationRequest_Builder {
        mResponseTypes = responseTypeValues
        return this
    }

    public func setGrantTypeValues(grantTypeValues: ArrayList<String>): RegistrationRequest_Builder {
        mGrantTypes = grantTypeValues
        return this
    }

    public func setSubjectType(subjectType: String): RegistrationRequest_Builder {
        mSubjectType = subjectType
        return this
    }

    public func setJwksUri(jwksUri: AuthUri): RegistrationRequest_Builder {
        mJwksUri = jwksUri
        return this
    }

    public func setJwks(jwks: JsonObject): RegistrationRequest_Builder {
        mJwks = jwks
        return this
    }

    public func setTokenEndpointAuthenticationMethod(tokenEndpointAuthenticationMethod: String): RegistrationRequest_Builder {
        mTokenEndpointAuthenticationMethod = tokenEndpointAuthenticationMethod
        return this
    }

    public func setAdditionalParameters(additionalParameters: Map<String, String>): RegistrationRequest_Builder {
        mAdditionalParameters = AdditionalParamsProcessor.checkAdditionalParams(additionalParameters, RegistrationRequest.BUILT_IN_PARAMS)
        return this
    }

    public func build(): RegistrationRequest {
    	return RegistrationRequest(
                    mConfiguration,
                    mRedirectUris,
                    mResponseTypes,
                    mGrantTypes,
                    mSubjectType,
                    mJwksUri,
                    mJwks,
                    mTokenEndpointAuthenticationMethod,
                    mAdditionalParameters)
    }
}