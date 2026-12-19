#import "Tweak.h"

@implementation CloseAllManager

// No Now Playing checks or media-app exclusions: every switcher card is eligible.
- (void)clearApp:(SBAppLayout *)layout switcher:(id)switcher {
    NSArray *displayItems = [layout allItems];
    if (displayItems.count == 0) return;

    for (SBDisplayItem *displayItem in displayItems) {
        NSString *bundleID = displayItem.bundleIdentifier;
        if (bundleID.length == 0) continue;
        [switcher _deleteAppLayoutsMatchingBundleIdentifier:bundleID];
    }
}
@end
