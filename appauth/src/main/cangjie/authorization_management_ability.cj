/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth
import ohos.ability.UIAbilityContext
import ohos.ability.Context
import ohos.ability.AbilityStage
import stdx.log.getGlobalLogger

class AuthorizationManagementActivity <: AbilityStage  {

    let logger = getGlobalLogger(("name", "Appouther"))

    static let KEY_AUTH_INTENT: String = "authIntent";

    static let KEY_AUTH_REQUEST: String = "authRequest";

    static let KEY_AUTH_REQUEST_TYPE: String = "authRequestType";

    static let KEY_COMPLETE_INTENT: String = "completeIntent";

    static let KEY_CANCEL_INTENT: String = "cancelIntent";

    static let KEY_AUTHORIZATION_STARTED: String = "authStarted";

    private var mAuthorizationStarted: Bool = false;
    private var mAuthIntent: ?Intent = Option<Intent>.None
    private var mAuthRequest: ?AuthorizationManagementRequest =Option<AuthorizationManagementRequest>.None
    private var mCompleteIntent: ?PendingIntent = Option<PendingIntent>.None
    private var mCancelIntent: ?PendingIntent = Option<PendingIntent>.None

    public static func createStartIntent(
            context: Context,
            request: AuthorizationManagementRequest,
            authIntent: Intent,
            completeIntent: ?PendingIntent,
            cancelIntent: ?PendingIntent): Intent {
        let intent = createBaseIntent(context);
        intent.putExtra(KEY_AUTH_INTENT, authIntent);
        intent.putExtra(KEY_AUTH_REQUEST, request.jsonSerializeString());
        intent.putExtra(KEY_AUTH_REQUEST_TYPE, AuthorizationManagementUtil.requestTypeFor(request)());
        intent.putExtra(KEY_COMPLETE_INTENT, Intent());
        intent.putExtra(KEY_CANCEL_INTENT, Intent());
        return intent;
    }

    static func createStartForResultIntent(
            context: Context,
            request: AuthorizationManagementRequest,
            authIntent: Intent): Intent {
        return createStartIntent(context, request, authIntent, Option<PendingIntent>.None, Option<PendingIntent>.None);
    }

    static func createResponseHandlingIntent(context: Context, responseUri: AuthUri): Intent {
        let intent = createBaseIntent(context);
        intent.setData(responseUri);
        intent.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP);
        return intent;
    }

    private static func createBaseIntent(context: Context): Intent {
        return Intent();
    }

    public func onCreate(savedInstanceState: ?Bundle) {
        if (savedInstanceState.isSome()) {
            extractState(savedInstanceState());
        } else {
        }
    }

    public func onResume() {

        if (!mAuthorizationStarted) {
            try {
                mAuthorizationStarted = true;
            } catch (e: Exception) {
                handleBrowserNotFound();
            }
            return;
        }

    }

    public func onNewIntent(intent: Intent) {

    }

    private func handleAuthorizationComplete() {
        let responseUri = Uri_Builder().build()
        let responseData = extractResponseData(responseUri);
        if (responseData.isNone()) {
            throw Exception("Failed to extract OAuth2 response from redirect");
            return;
        }
        responseData().setData(responseUri);

        sendResult(mCompleteIntent, responseData(), 8);
    }

    private func handleAuthorizationCanceled() {
        logger.debug("Authorization flow canceled by user")

        sendResult(mCancelIntent, Intent(), 0);
    }

    private func handleBrowserNotFound() {
        logger.debug("Authorization flow canceled due to missing browser");
        sendResult(mCancelIntent, Intent(), 0);
    }

    private func extractState(state: ?Bundle) {
        if (state.isNone()) {
            logger.warn("No stored state - unable to handle response");
            return
        }


        try {

        } catch (ex: Exception) {
            sendResult(
                    mCancelIntent,
                    Intent(),
                    8);
        }
    }

    private func sendResult(callback: ?PendingIntent, cancelData: Intent, resultCode: Int) {
        if (callback.isSome()) {
            try {
            } catch (e: Exception) {
                logger.error("Failed to send cancel intent ");
            }
        } else {
        }
    }

    private func extractResponseData(responseUri: AuthUri): ?Intent {
        return Intent()

    }
}