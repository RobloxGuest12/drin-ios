#import "Drin.h"

@implementation Drin

static Drin *sharedInstance = nil;

static NSString *const DrinVersion = @"0.3.0";

+ (instancetype)sharedInstance {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[Drin alloc] init];
    });
    return sharedInstance;
}

- (instancetype)init {
    if (self = [super init]) {
        // iOS port: package state is kept inside the rootless container
        // (/var/jb/Library/...) instead of the usual rootful prefixes.
    }
    return self;
}

- (NSString *)version {
    return DrinVersion;
}

- (void)installPackages:(NSArray<NSString *> *)packages {
    // TODO: Replace the apt-backed install flow with Sileo/repo-backed installs.
}

- (void)removePackages:(NSArray<NSString *> *)packages {
    // TODO: Replace the apt-backed remove flow with Sileo/repo-backed removals.
}

- (NSArray<NSString *> *)searchPackagesWithTerms:(NSArray<NSString *> *)terms {
    // TODO: Replace apt-cache style searches with repository index lookups.
    return nil;
}

- (NSDictionary<NSString *, NSString *> *)informationForPackageNamed:(NSString *)package {
    // TODO: Replace apt-cache show metadata lookups with repo metadata fetches.
    return nil;
}

@end
