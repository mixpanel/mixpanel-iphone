#import <UIKit/UIKit.h>

@import Mixpanel;

@interface AppDelegate : UIResponder <UIApplicationDelegate, MixpanelDelegate>

@property (strong, nonatomic) Mixpanel *mixpanel;

@end
