#import <Foundation/Foundation.h>

@interface RagnarokDiagnostics : NSObject

+ (void)start;
+ (void)log:(NSString *)message;
+ (void)checkBackend;

@end
