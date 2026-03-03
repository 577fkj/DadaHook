
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

%ctor {
    NSLog(@"[jdhook] Tweak loaded");
}

@interface _TtC9DadaStaff24NDDFullScreenWaterMarker : UIView

/* instance methods */
- (instancetype)initWithFrame:(CGRect)frame;
- (instancetype)initWithCoder:(NSCoder *)coder;

@end

%hook _TtC9DadaStaff24NDDFullScreenWaterMarker

- (instancetype)initWithFrame:(CGRect)frame {
    self = %orig(frame);
    if (self) {
        [self setHidden:YES];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = %orig(coder);
    if (self) {
        [self setHidden:YES];
    }
    return self;
}

- (void)didMoveToSuperview {
    %orig;
    [self setHidden:YES];
}

%end
