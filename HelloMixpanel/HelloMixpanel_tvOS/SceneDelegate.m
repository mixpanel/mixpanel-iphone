//
//  SceneDelegate.m
//  tvOS_Example
//
//  Copyright © Mixpanel. All rights reserved.
//

@import Mixpanel;
#import "SceneDelegate.h"

@implementation SceneDelegate

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    // The window and root view controller are created from the storyboard named by
    // UISceneStoryboardFile in Info.plist.
}

- (void)sceneWillResignActive:(UIScene *)scene {
    [[Mixpanel sharedInstance] track:@"Session"];
}

- (void)sceneDidEnterBackground:(UIScene *)scene {
    UIApplication *application = [UIApplication sharedApplication];
    self.bgTask = [application beginBackgroundTaskWithExpirationHandler:^{
        NSLog(@"%@ background task %lu cut short", self, (unsigned long)self.bgTask);
        
        [application endBackgroundTask:self.bgTask];
        self.bgTask = UIBackgroundTaskInvalid;
    }];
    
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        
        NSLog(@"%@ starting background task %lu", self, (unsigned long)self.bgTask);
        
        // track some events and set some people properties
        Mixpanel *mixpanel = [Mixpanel sharedInstance];
        [mixpanel registerSuperProperties:@{@"Background Super Property": @"Hi!"}];
        [mixpanel track:@"Background Event"];
        [mixpanel.people set:@"Entered Background" to:[NSDate date]];
        
        NSLog(@"%@ ending background task %lu", self, (unsigned long)self.bgTask);
        [application endBackgroundTask:self.bgTask];
        self.bgTask = UIBackgroundTaskInvalid;
    });
    
    NSLog(@"%@ dispatched background task %lu", self, (unsigned long)self.bgTask);
}

@end
