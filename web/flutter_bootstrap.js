{{flutter_js}}
{{flutter_build_config}}

(() => {
  const script = document.currentScript;
  const version = script ? new URL(script.src).searchParams.get('v') : null;
  if (version) {
    for (const build of _flutter.buildConfig.builds) {
      if (build.mainJsPath) {
        const entrypoint = new URL(build.mainJsPath, document.baseURI);
        entrypoint.searchParams.set('v', version);
        build.mainJsPath = entrypoint.href;
      }
    }
  }
  _flutter.loader.load().catch(() => window.deokiveLoadingFailed?.());
})();
