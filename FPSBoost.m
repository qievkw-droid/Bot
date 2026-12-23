#import <Foundation/Foundation.h>

// Schreibt Unreal-Engine-Grafikwerte in die Engine.ini, bevor das Spiel sie liest.
static NSString *const kBegin = @"; FPSBOOST-START";
static NSString *const kEnd   = @"; FPSBOOST-END";

static NSString *Block(void) {
    return [@[kBegin, @"[SystemSettings]",
        @"r.ViewDistanceScale=0.6",
        @"r.StaticMeshLODDistanceScale=2.0",
        @"r.SkeletalMeshLODBias=1",
        @"foliage.DensityScale=0",
        @"grass.DensityScale=0",
        @"r.ShadowQuality=0",
        @"r.Shadow.CSM.MaxCascades=0",
        @"r.VolumetricCloud=0",
        @"r.VolumetricFog=0",
        @"r.BloomQuality=0",
        @"r.DepthOfFieldQuality=0",
        @"r.MobileMSAA=1",
        @"r.MobileContentScaleFactor=1.5",
        kEnd] componentsJoinedByString:@"\n"];
}

static void Patch(NSString *path) {
    NSString *old = [NSString stringWithContentsOfFile:path usedEncoding:NULL error:nil] ?: @"";
    NSRange a = [old rangeOfString:kBegin], b = [old rangeOfString:kEnd];
    if (a.location != NSNotFound && b.location != NSNotFound && b.location > a.location)
        old = [old stringByReplacingCharactersInRange:
               NSMakeRange(a.location, NSMaxRange(b) - a.location) withString:@""];
    old = [old stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    NSString *out = [NSString stringWithFormat:@"%@\n\n%@\n", old, Block()];
    [out writeToFile:path atomically:YES encoding:NSUTF8StringEncoding error:nil];
}

__attribute__((constructor)) static void FPSBoostInit(void) {
    @autoreleasepool {
        NSFileManager *fm = NSFileManager.defaultManager;
        NSString *docs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
        NSString *cfg = [docs stringByAppendingPathComponent:@"FortniteGame/Saved/Config"];
        NSMutableSet *dirs = [NSMutableSet setWithArray:@[@"IOS", @"IOSClient"]];
        [dirs addObjectsFromArray:[fm contentsOfDirectoryAtPath:cfg error:nil] ?: @[]];
        NSMutableString *log = [NSMutableString stringWithString:@"FPSBoost geladen\n"];
        for (NSString *d in dirs) {
            NSString *dir = [cfg stringByAppendingPathComponent:d];
            BOOL isDir = NO;
            if ([fm fileExistsAtPath:dir isDirectory:&isDir] && !isDir) continue;
            [fm createDirectoryAtPath:dir withIntermediateDirectories:YES attributes:nil error:nil];
            NSString *ini = [dir stringByAppendingPathComponent:@"Engine.ini"];
            Patch(ini);
            [log appendFormat:@"%@\n", ini];
        }
        [log writeToFile:[docs stringByAppendingPathComponent:@"FPSBoost.txt"]
              atomically:YES encoding:NSUTF8StringEncoding error:nil];
    }
}
