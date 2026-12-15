@import Mixpanel;
#import "AppDelegate.h"
#import "ViewController.h"

// IMPORTANT!!! replace with your api token from https://mixpanel.com/account/
#define MIXPANEL_TOKEN @"YOUR_MIXPANEL_PROJECT_TOKEN"

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    [[NSUserDefaults standardUserDefaults] registerDefaults:@{@"mixpanelToken": MIXPANEL_TOKEN}];
    NSString *mixpanelToken = [[NSUserDefaults standardUserDefaults] stringForKey:@"mixpanelToken"];

    // Without a project token the SDK is not initialized. In release builds, SceneDelegate
    // shows an alert asking for one.
    if (!(mixpanelToken == nil || [mixpanelToken isEqualToString:@""] || [mixpanelToken isEqualToString:@"YOUR_MIXPANEL_PROJECT_TOKEN"])) {
        // Initialize the MixpanelAPI object
        self.mixpanel = [Mixpanel sharedInstanceWithToken:mixpanelToken trackAutomaticEvents:YES];
    }

    // Override point for customization after application launch.
    self.mixpanel.enableLogging = YES;
    
    // Set the upload interval to 20 seconds for demonstration purposes. This would be overkill for most applications.
    self.mixpanel.flushInterval = 20; // defaults to 60 seconds
    
    // Set some super properties, which will be added to every tracked event
    [self.mixpanel registerSuperProperties:@{@"Plan": @"Premium"}];

    // Set a profile property so a profile is created
    [self.mixpanel.people setOnce:@{@"$name": @"Demo User"}];

    // Track a test event
    [self.mixpanel track:@"HelloMixpanel"];

    // Identify using the generated distinctId so people queue is flushed
    [self.mixpanel identify:[self.mixpanel distinctId]];

    // Force a flush to make debugging easier
    [self.mixpanel flush];
    
    return YES;
}

#pragma mark - UISceneSession lifecycle

- (UISceneConfiguration *)application:(UIApplication *)application configurationForConnectingSceneSession:(UISceneSession *)connectingSceneSession options:(UISceneConnectionOptions *)options
{
    return [[UISceneConfiguration alloc] initWithName:@"Default Configuration" sessionRole:connectingSceneSession.role];
}

@end
