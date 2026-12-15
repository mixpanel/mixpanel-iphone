#import "HomeViewController.h"

@implementation HomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    switch (UIScreen.mainScreen.traitCollection.userInterfaceStyle) {
        case UIUserInterfaceStyleDark:
            self.view.backgroundColor = [UIColor clearColor];
            break;
        case UIUserInterfaceStyleLight:
        case UIUserInterfaceStyleUnspecified:
            break;
        default:
            break;
    }
    
}

@end
