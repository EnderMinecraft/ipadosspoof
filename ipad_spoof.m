#import <UIKit/UIKit.h>
#import <objc/runtime.h>

static UIUserInterfaceIdiom (*orig_idiom)(id, SEL);
static UIUserInterfaceIdiom hook_idiom(id self, SEL _cmd) {
    return UIUserInterfaceIdiomPad;
}

__attribute__((constructor))
static void init_ipad_spoof(void) {
    Method m = class_getInstanceMethod([UIDevice class], @selector(userInterfaceIdiom));
    if (m) {
        orig_idiom = (UIUserInterfaceIdiom (*)(id, SEL))method_getImplementation(m);
        method_setImplementation(m, (IMP)hook_idiom);
    }
}