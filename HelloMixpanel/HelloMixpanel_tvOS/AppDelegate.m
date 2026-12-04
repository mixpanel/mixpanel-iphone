//
//  AppDelegate.m
//  tvOS_Example
//
//  Copyright © Mixpanel. All rights reserved.
//

@import Mixpanel;
#import "AppDelegate.h"

// IMPORTANT!!! replace with your api token from https://mixpanel.com/account/
#define MIXPANEL_TOKEN @"YOUR_MIXPANEL_PROJECT_TOKEN"

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.mixpanel = [Mixpanel sharedInstanceWithToken:MIXPANEL_TOKEN trackAutomaticEvents:YES];
    self.mixpanel.flushInterval = 20; // defaults to 60 seconds
    
    // Set some super properties, which will be added to every tracked event
    [self.mixpanel registerSuperProperties:@{@"Plan": @"Premium"}];
    
    // Start timing the session, then we'll have a duration when the user leaves the app
    [self.mixpanel timeEvent:@"Session"];
    
    return YES;
}

#pragma mark - UISceneSession lifecycle

- (UISceneConfiguration *)application:(UIApplication *)application configurationForConnectingSceneSession:(UISceneSession *)connectingSceneSession options:(UISceneConnectionOptions *)options {
    return [[UISceneConfiguration alloc] initWithName:@"Default Configuration" sessionRole:connectingSceneSession.role];
}

@end
