/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth
import std.collection.TreeSet
import std.collection.HashSet
import std.collection.ReadOnlySet
import std.collection.TreeMap
import std.collection.Map
import std.collection.Set
import stdx.encoding.json.JsonObject
import stdx.encoding.url.URL


class AdditionalParamsProcessor {
    private init() {}

    // android中是返回不可修改的Set集合
    static func builtInParams(params: Array<String>): HashSet<String> {
        var set: HashSet<String> = HashSet<String>(params)
        return set
    }

    static func checkAdditionalParams(params: Map<String, String>, builtInParams: HashSet<String>): TreeMap<String, String> {
        var additionalParams: TreeMap<String, String> = TreeMap<String, String>()
        var keys = params.keys()
        for (key in keys) {
        	if (key.isEmpty()) {
        		throw NoneValueException("additional parameter keys cannot be null")
        	}
            var value = params.get(key).getOrThrow()
            if (value.isEmpty()) {
            	throw NoneValueException("additional parameter ${key} values cannot be null")
            }
            if (builtInParams.contains(key)) {
            	throw IllegalArgumentException("Parameter ${key} is directly supported via the authorization request builder, use the builder method instead")
            }
            additionalParams.add(key, value)
        }
        return additionalParams
    }

    static func extractAdditionalParams(json: JsonObject, builtInParams: HashSet<String>): TreeMap<String, String> {
        var additionalParams: TreeMap<String, String> = TreeMap<String, String>()
        var valueMap = json.getFields()
        var keys = valueMap.keys()
        for (key in keys) {
            if (!builtInParams.contains(key)) {
            	var value = valueMap.get(key).getOrThrow().toString()
                additionalParams.add(key, value)
            }
        }
        return additionalParams
    }

    static func extractAdditionalParams(uri: AuthUri, builtInParams: HashSet<String>): TreeMap<String, String> {
        var additionalParams: TreeMap<String, String> = TreeMap<String, String>()
        for (param in uri.getQueryParameterNames()) {
        	if (!builtInParams.contains(param)) {
                additionalParams.add(param, uri.getQueryParameter(param))
            }
        }
        return additionalParams
    }
}