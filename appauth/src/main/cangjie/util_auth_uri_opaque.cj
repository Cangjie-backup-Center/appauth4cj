/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth

class OpaqueUri <: AuthUri {
	private let scheme: String
    private let ssp: Part
    private let fragment: Part

    var cachedString: String = AuthUri.NOT_CACHED

    OpaqueUri(scheme: String, ssp: Part, fragment: Part) {
        this.scheme = scheme
        this.ssp = ssp
        this.fragment = fragment
    }

    public func isHierarchical(): Bool {
        return false
    }

    public func getScheme(): String {
        return scheme
    }

    public func getSchemeSpecificPart(): String {
        return ssp.getDecoded()
    }

    public func getEncodedSchemeSpecificPart(): String {
        return ssp.getEncoded()
    }

    public func getAuthority(): String {
        return ""
    }

    public func getEncodedAuthority(): String {
        return ""
    }

    public func getPath(): String {
        return ""
    }

    public func getEncodedPath(): String {
        return ""
    }

    public func getQuery(): String {
        return ""
    }

    public func getEncodedQuery(): String {
        return ""
    }

    public func getFragment(): String {
        return fragment.getDecoded()
    }

    public func getEncodedFragment(): String {
        return fragment.getEncoded()
    }

    public func toString(): String {
        if (cachedString != AuthUri.NOT_CACHED) {
        	return cachedString
        }
        var builder = StringBuilder()
        builder.append("${scheme}:")
        builder.append("getEncodedSchemeSpecificPart()")

        if (!fragment.isEmpty()) {
        	builder.append("#${fragment.getEncoded()}")
        }
        cachedString = builder.toString()
        return cachedString
    }

    public func buildUpon(): Uri_Builder {
        return Uri_Builder().setScheme(scheme).setOpaquePart(ssp).setFragment(fragment)
    }

}