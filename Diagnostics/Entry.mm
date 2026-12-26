#import "Diagnostics.h"

__attribute__((constructor))
static void RagnarokInitialize(void) {

    @autoreleasepool {

        dispatch_async(
            dispatch_get_main_queue(), ^{

                [RagnarokDiagnostics start];

                [RagnarokDiagnostics checkBackend];

            }
        );
    }
}
