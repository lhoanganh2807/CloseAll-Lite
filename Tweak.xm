#import "Tweak.h"

%hook SBAppSwitcherScrollView
%property (nonatomic, strong) UIButton *closeAllButton;
%property (nonatomic, strong) _UIBackdropViewSettings *blurViewSettings;
%property (nonatomic, strong) _UIBackdropView *blurView;

- (void)didMoveToWindow {
    %orig;
    if (!self.closeAllButton) [self addButton];
}

%new
- (void)addButton {
    if (!self.superview) return;

    self.closeAllButton = [UIButton buttonWithType:UIButtonTypeCustom];
    self.closeAllButton.titleEdgeInsets = UIEdgeInsetsMake(-2, -2, -2, -2);
    self.closeAllButton.contentMode = UIViewContentModeCenter;
    [self.closeAllButton addTarget:self action:@selector(closeAll)
                  forControlEvents:UIControlEventTouchUpInside];
    self.closeAllButton.frame = CGRectMake(0, 0, 55, 25);
    self.closeAllButton.layer.masksToBounds = YES;
    self.closeAllButton.layer.cornerRadius = self.closeAllButton.frame.size.height / 3;
    [self.closeAllButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.closeAllButton.backgroundColor = [UIColor clearColor];
    [self.closeAllButton setTitle:@"Close" forState:UIControlStateNormal];
    self.closeAllButton.titleLabel.font = [UIFont boldSystemFontOfSize:12];

    [self addBlurToButton];
    [self.superview insertSubview:self.closeAllButton atIndex:12];

    self.closeAllButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.closeAllButton.widthAnchor constraintEqualToConstant:55].active = YES;
    [self.closeAllButton.heightAnchor constraintEqualToConstant:25].active = YES;
    [self.closeAllButton.rightAnchor constraintEqualToAnchor:self.superview.rightAnchor constant:-13].active = YES;
    [self.closeAllButton.topAnchor constraintEqualToAnchor:self.superview.topAnchor constant:10].active = YES;

    self.closeAllButton.alpha = 0;
    self.blurView.alpha = 0;
    [UIView animateWithDuration:0.3 animations:^{
        self.closeAllButton.alpha = 1;
        self.blurView.alpha = 1;
    }];
}

- (void)setScrollEnabled:(BOOL)arg1 {
    %orig;
    CGFloat alpha = arg1 ? 1.0 : 0.0;
    [UIView animateWithDuration:0.3 animations:^{
        self.closeAllButton.alpha = alpha;
        self.blurView.alpha = alpha;
    }];
}

%new
- (void)addBlurToButton {
    if (!self.superview || !self.closeAllButton) return;
    self.blurViewSettings = [_UIBackdropViewSettings settingsForStyle:4005];
    self.blurView = [[_UIBackdropView alloc] initWithSettings:self.blurViewSettings];
    self.blurView.frame = self.closeAllButton.bounds;
    self.blurView.layer.masksToBounds = YES;
    self.blurView.layer.cornerRadius = self.closeAllButton.frame.size.height / 3;
    [self.superview insertSubview:self.blurView atIndex:11];

    self.blurView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.blurView.widthAnchor constraintEqualToConstant:55].active = YES;
    [self.blurView.heightAnchor constraintEqualToConstant:25].active = YES;
    [self.blurView.rightAnchor constraintEqualToAnchor:self.superview.rightAnchor constant:-13].active = YES;
    [self.blurView.topAnchor constraintEqualToAnchor:self.superview.topAnchor constant:10].active = YES;
}

%new
- (void)closeAll {
    [UIView animateWithDuration:0.3 delay:0 usingSpringWithDamping:0.7
          initialSpringVelocity:0.2 options:0 animations:^{
        self.closeAllButton.backgroundColor = [UIColor whiteColor];
        [self.closeAllButton setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    } completion:nil];

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        [UIView animateWithDuration:0.3 delay:0 usingSpringWithDamping:0.7
              initialSpringVelocity:0.2 options:0 animations:^{
            self.closeAllButton.backgroundColor = [UIColor clearColor];
            [self.closeAllButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        } completion:nil];
    });

    CloseAllManager *manager = [[CloseAllManager alloc] init];
    id switcher = nil;
    if (@available(iOS 16.0, *)) {
        switcher = [%c(SBMainSwitcherControllerCoordinator) sharedInstance];
    } else {
        switcher = [%c(SBMainSwitcherViewController) sharedInstance];
    }
    NSArray *layouts = [[switcher recentAppLayouts] copy];
    if (layouts.count == 0) {
        [self emptyArrayCloseAttempt];
        return;
    }

    for (SBAppLayout *layout in layouts) {
        AudioServicesPlaySystemSound(1519);
        [manager clearApp:layout switcher:switcher];
    }
}

%new
- (void)emptyArrayCloseAttempt {
    AudioServicesPlaySystemSound(1521);
    CAKeyframeAnimation *anim = [CAKeyframeAnimation animationWithKeyPath:@"transform"];
    anim.values = @[
        [NSValue valueWithCATransform3D:CATransform3DMakeTranslation(-5.0f, 0.0f, 0.0f)],
        [NSValue valueWithCATransform3D:CATransform3DMakeTranslation(5.0f, 0.0f, 0.0f)]
    ];
    anim.autoreverses = YES;
    anim.repeatCount = 2.0f;
    anim.duration = 0.07f;
    [self.closeAllButton.layer addAnimation:anim forKey:@"shake"];
    [self.blurView.layer addAnimation:anim forKey:@"shakeBlur"];
}
%end

%hook SBSwitcherAppSuggestionViewController
- (void)viewWillAppear:(BOOL)arg1 {
    %orig;
    self.view.hidden = YES;
}
- (void)viewDidLoad {
    %orig;
    self.view.hidden = YES;
}
%end
