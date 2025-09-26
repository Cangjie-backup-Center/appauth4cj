/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth
import std.collection.HashMap
import std.collection.HashSet
import std.collection.Set
import std.collection.Map
import stdx.encoding.json.JsonObject
import std.collection.map
import ohos.hilog.Hilog


class PendingIntent {
    var s = ""
    public init(){
        s = "ss"
    }
}

class Bundle {
    var s = ""
    public init(){
        s = "ss"
    }
}

class Intent {
    var s = ""
    public static let FLAG_ACTIVITY_CLEAR_TOP = 0x04000000;
    public init(){
        s = "ss"
    }
    public func putExtra(key: String, intent: ?Intent){

    }

    public func putExtra(key: String, str: String){

    }

    public func setData(data: AuthUri){

    }
    public func addFlags(data: Int){

    }

}

public class EndSessionRequest<: AuthorizationManagementRequest {
    public static let PARAM_ID_TOKEN_HINT = "id_token_hint"
    public static let PARAM_POST_LOGOUT_REDIRECT_URI = "post_logout_redirect_uri"
    public static let PARAM_STATE = "state"
    public static let PARAM_UI_LOCALES = "ui_locales"

    public static let BUILT_IN_PARAMS: HashSet<String> = AdditionalParamsProcessor.builtInParams([PARAM_ID_TOKEN_HINT, PARAM_POST_LOGOUT_REDIRECT_URI, PARAM_STATE, PARAM_UI_LOCALES])


    private static let KEY_CONFIGURATION = "configuration"
    private static let KEY_ID_TOKEN_HINT = "id_token_hint"
    private static let KEY_POST_LOGOUT_REDIRECT_URI = "post_logout_redirect_uri"
    private static let KEY_STATE = "state"
    private static let KEY_UI_LOCALES = "ui_locales"
    private static let KEY_ADDITIONAL_PARAMETERS = "additionalParameters"

    var configuration: AuthorizationServiceConfiguration

    var idTokenHint: String

    var postLogoutRedirectUri: ?AuthUri

    var state: String

    public var uiLocales: String

    var additionalParameters: Map<String, String>

    public init(configuration: AuthorizationServiceConfiguration, idTokenHint: String, postLogoutRedirectUri: ?AuthUri, state: String, uiLocales: String, additionalParameters: Map<String, String>) {
        this.configuration = configuration
        this.idTokenHint = idTokenHint
        this.postLogoutRedirectUri = postLogoutRedirectUri
        this.state = state
        this.uiLocales = uiLocales
        this.additionalParameters = additionalParameters
    }

    public override func getState(): String {
        return state
    }

    public func gePostLogoutRedirectUri(): ?AuthUri {
        return postLogoutRedirectUri
    }

    public func getIdTokenHint(): ?String {
        return idTokenHint
    }

    public func getUiLocales(): Set<String> {
        return AsciiStringListUtil.stringToSet(uiLocales)
    }

    public func geAdditionalParameters(): Map<String, String> {
        return additionalParameters
    }

    public func toUri(): AuthUri {
        var uriBuilder =  Uri_Builder()
        UriUtil.appendQueryParameterIfNotNull(uriBuilder, PARAM_ID_TOKEN_HINT, idTokenHint)
        UriUtil.appendQueryParameterIfNotNull(uriBuilder, PARAM_STATE, state);
        UriUtil.appendQueryParameterIfNotNull(uriBuilder, PARAM_UI_LOCALES, uiLocales);
        if (let Some(rUri) <- postLogoutRedirectUri) {
        	uriBuilder.appendQueryParameter(PARAM_POST_LOGOUT_REDIRECT_URI,
                    rUri.toString())
        }
        var keys = additionalParameters.keys()
        for (key in keys) {
            uriBuilder.appendQueryParameter(key, additionalParameters.get(key).getOrThrow())
        }
        return uriBuilder.build()
    }

    public func jsonSerialize(): JsonObject {
        var json = JsonObject()
        JsonUtil.put(json, KEY_CONFIGURATION, configuration.toJson())
        JsonUtil.putIfNotNull(json, KEY_ID_TOKEN_HINT, idTokenHint)
        JsonUtil.putIfNotNull(json, KEY_POST_LOGOUT_REDIRECT_URI, postLogoutRedirectUri)
        JsonUtil.putIfNotNull(json, KEY_STATE, state)
        JsonUtil.putIfNotNull(json, KEY_UI_LOCALES, uiLocales)
        JsonUtil.put(json, KEY_ADDITIONAL_PARAMETERS,
        JsonUtil.mapToJsonObject(additionalParameters))
        return json
    }

    public func jsonSerializeString(): String {
        return jsonSerialize().toString()
    }

    public static func jsonDeserialize(json: JsonObject): EndSessionRequest {
    	return EndSessionRequest(
                AuthorizationServiceConfiguration.fromJson(json[KEY_CONFIGURATION].asObject()),
                JsonUtil.getStringIfDefined(json, KEY_ID_TOKEN_HINT),
                JsonUtil.getUriIfDefined(json, KEY_POST_LOGOUT_REDIRECT_URI),
                JsonUtil.getStringIfDefined(json, KEY_STATE),
                JsonUtil.getStringIfDefined(json, KEY_UI_LOCALES),
                JsonUtil.getStringMap(json, KEY_ADDITIONAL_PARAMETERS))
    }
}

public class EndSessionRequest_Builder {

    private var mConfiguration: AuthorizationServiceConfiguration

    private var mIdTokenHint: String = ""

    private var mPostLogoutRedirectUri: ?AuthUri = None

    private var mState: String = ""

    private var mUiLocales: String = ""

    private var mAdditionalParameters: Map<String, String> = HashMap<String, String>()

    public init(configuration: AuthorizationServiceConfiguration) {
        mConfiguration = configuration
        setState(AuthorizationManagementUtil.generateRandomState())
    }

    public func setIdTokenHint(idTokenHint: String): EndSessionRequest_Builder {
        mIdTokenHint = idTokenHint
        return this
    }

    public func setPostLogoutRedirectUri(postLogoutRedirectUri: AuthUri): EndSessionRequest_Builder {
        mPostLogoutRedirectUri = postLogoutRedirectUri
        return this
    }

    public func setState(state: String): EndSessionRequest_Builder {
        mState = state
        return this
    }

    public func setUiLocales(uiLocales: String): EndSessionRequest_Builder {
        mUiLocales = uiLocales
        return this
    }

    public func setUiLocalesValues(uiLocalesValues: Array<String>): EndSessionRequest_Builder {
        if (uiLocalesValues.isEmpty()) {
        	mUiLocales = ""
        } else {
        	mUiLocales = AsciiStringListUtil.iterableToString(uiLocalesValues)
        }
        return this
    }

    public func setAdditionalParameters(additionalParameters: Map<String, String>): EndSessionRequest_Builder {
        mAdditionalParameters = additionalParameters
        return this
    }
    public func build(): EndSessionRequest {
        return EndSessionRequest(
            mConfiguration,
            mIdTokenHint,
            mPostLogoutRedirectUri,
            mState,
            mUiLocales,
            mAdditionalParameters)
    }
}