/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth

import stdx.encoding.json.JsonObject

public abstract class AuthorizationManagementResponse {

    public func getState(): String

//    public func toIntent(): Intent

    /**
     * Produces a JSON representation of the request for persistent storage or local transmission
     * (e.g. between activities).
     */
    public func jsonSerialize(): JsonObject

    /**
     * Produces a JSON representation of the end session response for persistent storage or local
     * transmission (e.g. between activities). This method is just a convenience wrapper
     * for {@link #jsonSerialize()}, converting the JSON object to its string form.
     */
    public open func jsonSerializeString(): String {
        return jsonSerialize().toString()
    }
}
