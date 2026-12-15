#import <UIKit/UIKit.h>

@interface SceneDelegate : UIResponder <UIWindowSceneDelegate>

@property (strong, nonatomic) UIWindow *window;

@property (strong, nonatomic) NSDate *startTime;

@property (nonatomic) UIBackgroundTaskIdentifier bgTask;

@end
