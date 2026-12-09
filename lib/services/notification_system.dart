/// Handles desktop notifications for the application.
///
/// The previous implementation depended on `desktoasts`, which has been
/// discontinued and is not compatible with current Flutter releases. The
/// notification code that used it was already disabled, so this service is
/// kept as a no-op to preserve the application's public API. It can be
/// reimplemented with a maintained package such as `win_toast` when desktop
/// notifications are needed again.
class AppNotifications {}
