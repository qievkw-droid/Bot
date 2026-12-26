
#import <Foundation/Foundation.h>

@interface RagnarokDiagnostics : NSObject

+ (void)logMessage:(NSString *)message;
+ (void)checkBackend;

@end
