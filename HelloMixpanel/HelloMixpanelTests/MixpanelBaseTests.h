//
//  MixpanelBaseTests.h
//  HelloMixpanel
//
//  Copyright © Mixpanel. All rights reserved.
//

#import <XCTest/XCTest.h>
#import "Mixpanel.h"

@interface MixpanelBaseTests : XCTestCase  <MixpanelDelegate>

@property (nonatomic, strong) Mixpanel *mixpanel;
@property (atomic) BOOL mixpanelWillFlush;

- (void)flushAndWaitForMixpanelQueues:(Mixpanel *)mixpanel;
- (void)waitForMixpanelQueues:(Mixpanel *)mixpanel;
- (void)waitForAsyncQueue;
- (void)removeDBfile:(NSString *)token;

// Sends this instance's requests to an in-process stub that answers 200 "1", instead of api.mixpanel.com.
// Returns the requests it receives, each as @{@"path": ..., @"body": <decoded JSON>}.
- (NSArray<NSDictionary *> *)stubNetworkForMixpanel:(Mixpanel *)mixpanel;

- (UIViewController *)topViewController;
- (void)assertDefaultPeopleProperties:(NSDictionary *)p;
- (NSDictionary *)allPropertyTypes;

- (NSString *)randomTokenId;
- (void)timeDelay;
- (BOOL)isDateString:(NSString *)dateString equalToDate:(NSDate *)date;
- (NSArray *)eventQueue:(NSString *)token;
- (NSArray *)peopleQueue:(NSString *)token;
- (NSArray *)unIdentifiedPeopleQueue:(NSString *)token;
- (NSArray *)groupQueue:(NSString *)token;

@end
