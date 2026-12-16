#import <UIKit/UIKit.h>

/// Reports YES for closed, NO for open, and nil if hinge state is unavailable.
void AbsorbObserveReaderHinge(UIView * _Nonnull view,
                              void (^ _Nonnull changed)(NSNumber * _Nullable));
