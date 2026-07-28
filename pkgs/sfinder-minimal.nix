{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:
buildNpmPackage rec {
  pname = "sfinder-strict-minimal";
  version = "0.3.0";

  src = fetchFromGitHub {
    owner = "eight04";
    repo = "sfinder-strict-minimal";
    rev = "v${version}";
    hash = "sha256-J6ZxH7R+xBKMGAzfwFH6Xzw8ZBmU0LFt0Pn6E/LZfM0=";
  };

  npmDepsHash = "sha256-4zzMNRF6xje+lRfDcZOwTn0IozG1RjOZqHUn72muJ6Y=";

  dontNpmBuild = true;

  meta = with lib; {
    homepage = "https://github.com/eight04/sfinder-strict-minimal";
    description = "A post processing tool that finds the minimal solution combination to cover all patterns";
    platforms = platforms.linux;
    mainProgram = "sfinder-minimal";
    license = licenses.mit;
  };
}
