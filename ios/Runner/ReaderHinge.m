#import "ReaderHinge.h"

void AbsorbObserveReaderHinge(UIView *view, void (^changed)(NSNumber *)) {
  // The Swift caller is available in all builds. Older SDKs cannot resolve
  // UIKit's hinge types, even inside a runtime availability check.
#if __IPHONE_OS_VERSION_MAX_ALLOWED >= 270100
  if (@available(iOS 27.1, *)) {
    UIHingeInteraction *interaction = [[UIHingeInteraction alloc]
        initWithUpdateHandler:^(__unused UIHingeInteraction *sender,
                                UIHingeInteractionUpdate *update) {
          UIHinge *hinge = update.hinge;
          if (hinge == nil) {
            changed(nil);
            return;
          }
          switch (hinge.status) {
            case UIHingeStatusClosed:
              changed(@YES);
              break;
            case UIHingeStatusFullyOpen:
            case UIHingeStatusPartiallyOpen:
              changed(@NO);
              break;
            default:
              changed(nil);
              break;
          }
        }];
    [view addInteraction:interaction];
    return;
  }
#endif
  changed(nil);
}
