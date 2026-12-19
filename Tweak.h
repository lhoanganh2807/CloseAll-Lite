#import <UIKit/UIKit.h>
#import <AudioToolbox/AudioServices.h>
#import <QuartzCore/QuartzCore.h>

@interface _UIBackdropView : UIView
- (id)initWithSettings:(id)settings;
@end

@interface _UIBackdropViewSettings : NSObject
+ (id)settingsForStyle:(long long)style;
@end

@interface SBMainSwitcherControllerCoordinator : NSObject
+ (id)sharedInstance;
- (NSArray *)recentAppLayouts;
- (void)_deleteAppLayoutsMatchingBundleIdentifier:(NSString *)bundleIdentifier;
@end

@interface SBMainSwitcherViewController : NSObject
+ (id)sharedInstance;
- (NSArray *)recentAppLayouts;
- (void)_deleteAppLayoutsMatchingBundleIdentifier:(NSString *)bundleIdentifier;
@end

@interface SBDisplayItem : NSObject
@property (nonatomic, copy, readonly) NSString *bundleIdentifier;
@end

@interface SBAppLayout : NSObject
- (NSArray *)allItems;
@end

@interface SBAppSwitcherScrollView : UIScrollView
@property (nonatomic, strong) UIButton *closeAllButton;
@property (nonatomic, strong) _UIBackdropViewSettings *blurViewSettings;
@property (nonatomic, strong) _UIBackdropView *blurView;
- (void)closeAll;
- (void)addButton;
- (void)addBlurToButton;
- (void)emptyArrayCloseAttempt;
@end

@interface CloseAllManager : NSObject
- (void)clearApp:(SBAppLayout *)item switcher:(id)switcher;
@end

@interface SBSwitcherAppSuggestionViewController : UIViewController
@end
