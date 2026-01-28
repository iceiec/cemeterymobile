'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "eb4b0dd3d8a842858a6c3008e7abadc7",
"assets/AssetManifest.bin.json": "286ec466635f331411627a938dae8682",
"assets/AssetManifest.json": "c4fce8968e4372f03d453dfb949dc9b2",
"assets/assets/audios/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/fonts/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/fonts/Lexend%2520Deca-Regular.ttf": "47e7cf64af81a528d189b300dfe60c30",
"assets/assets/fonts/Oswald-Regular.ttf": "a7ccbd3cd9a9ff21ec41086dcc23ebe6",
"assets/assets/images/7f379018-4324-45ff-bbf4-ef2dd327d414.png": "6cb92179493ad5a1ef1fe5fcd710d012",
"assets/assets/images/baliwag_city_aerial.png": "e67e4bc2840b2ce04ef92a3652311693",
"assets/assets/images/baliwag_city_aerial_layer.png": "f8e283ed9dda96d479213719659e680e",
"assets/assets/images/BSS-IMG-1.jpg": "62eb958ed34633fc104fb7b1034edd9c",
"assets/assets/images/BSS-IMG-10.jpg": "091b221673a9a7dc01af15e705cd4522",
"assets/assets/images/BSS-IMG-12.jpg": "c6dd1dd4219fd93f9f847dc6ceccb3f5",
"assets/assets/images/BSS-IMG-13.jpg": "79db94510707987ec77f543f8f59f1e1",
"assets/assets/images/BSS-IMG-14.jpg": "18b0cb8662d25a5681914f7ea49e5cce",
"assets/assets/images/BSS-IMG-15.jpg": "23087448923dbb7341d9569eab0673ad",
"assets/assets/images/BSS-IMG-16.jpg": "6bb30a19868f52ccd032530436bb7f95",
"assets/assets/images/BSS-IMG-2.jpg": "6b1ffaf88ec413ade6693cf4b2bb72cb",
"assets/assets/images/BSS-IMG-3.jpg": "a1e3d441347230dc311ee9970f47ac90",
"assets/assets/images/BSS-IMG-4.jpg": "61ae5a79bd8646d08d3fa1659bb0a44a",
"assets/assets/images/BSS-IMG-5.jpg": "ab532fc2db7fc59d02b651189c532616",
"assets/assets/images/BSS-IMG-6.jpg": "23fca1593ee6202bcbdcd9176c928874",
"assets/assets/images/BSS-IMG-7.jpg": "52a4faa21a2e54c1939a0c81e767fe3b",
"assets/assets/images/BSS-IMG-8.jpg": "3f4de50d975a3105c006d24280b15bd6",
"assets/assets/images/BSS-IMG-9.jpg": "d41426f13fb901dedcd81bd0a7efc4a5",
"assets/assets/images/cemetery_kiosk.jpg": "15f420944c109901f81573ec3ae19ab8",
"assets/assets/images/cemetery_map.jpg": "feaba7bed89772bc35a0e84e0fc2b7c1",
"assets/assets/images/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/images/gcash-logo-png_seeklogo-522261.png": "a33ed95fff37c429779689858e38db17",
"assets/assets/images/logo.png": "092667e01dc43485a18989c3b1d7cc3a",
"assets/assets/images/LS-IMG-1.jpg": "49a78e7321e8e5f4b1cc9a92a5c8fa15",
"assets/assets/images/LS-IMG-10.jpg": "43fd1268b8a64bda46ff19f8ba6f19cf",
"assets/assets/images/LS-IMG-11.jpg": "2df41a182aab5d4c30f1e30421645346",
"assets/assets/images/LS-IMG-12.jpg": "0e66292283f4a3cc055b2e27b8ea3185",
"assets/assets/images/LS-IMG-13.jpg": "fd46245977afb2e86a3e8d28e0363d28",
"assets/assets/images/LS-IMG-2.jpg": "ca29ae0a5992af3bb0b6dc7bb3efe9f6",
"assets/assets/images/LS-IMG-3.jpg": "770e6d8771957f7b97cb6ff08b03cb85",
"assets/assets/images/LS-IMG-4.jpg": "ca5d7a29b3f94c7350ab6324e58a8f7d",
"assets/assets/images/LS-IMG-5.jpg": "265609e328c857342c58f2ed2f171d8d",
"assets/assets/images/LS-IMG-6.jpg": "cdc665fb1ee4c47b6c1af55e8f961c9e",
"assets/assets/images/LS-IMG-7.jpg": "d69c116f80045142c8cf66c212c9e50d",
"assets/assets/images/LS-IMG-8.jpg": "c4a009a7860fdb9542817d18875ef8b8",
"assets/assets/images/LS-IMG-9.jpg": "fa2d91a8f25456194eb49c6983624243",
"assets/assets/images/masterCard@2x.png": "0d0745b5df5adc69236bdb9c38a2bf67",
"assets/assets/images/paymongo.png": "97e4c087e637361816dba7e22e693e80",
"assets/assets/images/RS-IMG-1.jpg": "eb453060140f1faf80138cdc23848578",
"assets/assets/images/RS-IMG-10.jpg": "840c017279c03fffb895c7d78664ac03",
"assets/assets/images/RS-IMG-11.jpg": "bd15c517bd1fee53c66c994229fd8f35",
"assets/assets/images/RS-IMG-12.jpg": "891930be07fae3a99f755afd28914ff6",
"assets/assets/images/RS-IMG-13.jpg": "c9e57e9f16c2e28b1e3d258297cd407e",
"assets/assets/images/RS-IMG-14.jpg": "7aff91128db173e5880094dae3731903",
"assets/assets/images/RS-IMG-15.jpg": "4e92745ae3a8880ca87de9426e4883bf",
"assets/assets/images/RS-IMG-2.jpg": "fd4a7d0b2a0736bba4c0fb08953c6878",
"assets/assets/images/RS-IMG-3.jpg": "c691c8a95349b709796fb501a5f2ede6",
"assets/assets/images/RS-IMG-4.jpg": "8acc47035ff0d1f36c7566ca42ddddab",
"assets/assets/images/RS-IMG-5.jpg": "5fe2a3d3918911caaef74268cec49647",
"assets/assets/images/RS-IMG-6.jpg": "354da180f4dab14176a6e80ad6e5adf4",
"assets/assets/images/RS-IMG-7.jpg": "55f695912874644eccfcf56e0d1c059f",
"assets/assets/images/RS-IMG-8.jpg": "4118b4aa0c2015b525116f2a3eeb644b",
"assets/assets/images/RS-IMG-9.jpg": "a2fb6ba5ba3acfab8b782ea3a1c944e5",
"assets/assets/images/TS-IMG-1.jpg": "3b893146a0771ed13e6d8479ce5079e7",
"assets/assets/images/TS-IMG-10.jpg": "f7e3b84bf19f8af60d340aa8cbadf5bb",
"assets/assets/images/TS-IMG-11.jpg": "b11c43cc1e92e4a17720e7fc40777fd2",
"assets/assets/images/TS-IMG-12.jpg": "1423b10915f9d8117ac7473232d4809c",
"assets/assets/images/TS-IMG-13.jpg": "305b65ff1389b9b349588fd200273c82",
"assets/assets/images/TS-IMG-14.jpg": "2ca6f1fc592d1bde3743c428a1fc9dc0",
"assets/assets/images/TS-IMG-15.jpg": "e6e6e8d2d813f5256e0cb1972284882b",
"assets/assets/images/TS-IMG-16.jpg": "b11582fb73bdf95f079caa29f7ab819e",
"assets/assets/images/TS-IMG-17.jpg": "4d50776df79eb2a83e50be08598b5bbc",
"assets/assets/images/TS-IMG-2.jpg": "ba3d540aca93caa1bb613f9eb55eaa9e",
"assets/assets/images/TS-IMG-3.jpg": "1811d53a43628d66afd8dc7eef4f2aa6",
"assets/assets/images/TS-IMG-4.jpg": "9b4e3ddfef5ff529da7be6687b6e3cac",
"assets/assets/images/TS-IMG-5.jpg": "cfc561404a45bee3203b0a473803adc5",
"assets/assets/images/TS-IMG-6.jpg": "69a99be0f53b0824a5628e5dd1b61143",
"assets/assets/images/TS-IMG-7.jpg": "2f2438cc436ad9dc38d7e5284aaa8a03",
"assets/assets/images/TS-IMG-8.jpg": "c6dde686b4fd0159024d861f59d20892",
"assets/assets/images/TS-IMG-9.jpg": "d5468a1c8c6e6b1438cd291a88852c8d",
"assets/assets/jsons/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/pdfs/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/rive_animations/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/videos/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/FontManifest.json": "67a28da3784fc091c2f816d615fbf08a",
"assets/fonts/MaterialIcons-Regular.otf": "c14b3dd068ff494820fd21600d3270ea",
"assets/NOTICES": "89b31e732e8624f1075db21bd0e69c8c",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/packages/font_awesome_flutter/lib/fonts/fa-brands-400.ttf": "fab7455b18f16cba43c29c85c4439de0",
"assets/packages/font_awesome_flutter/lib/fonts/fa-regular-400.ttf": "f3307f62ddff94d2cd8b103daf8d1b0f",
"assets/packages/font_awesome_flutter/lib/fonts/fa-solid-900.ttf": "6895c3cb47fbd7136ec82cff1bd8f87b",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"canvaskit/canvaskit.js": "140ccb7d34d0a55065fbd422b843add6",
"canvaskit/canvaskit.js.symbols": "58832fbed59e00d2190aa295c4d70360",
"canvaskit/canvaskit.wasm": "07b9f5853202304d3b0749d9306573cc",
"canvaskit/chromium/canvaskit.js": "5e27aae346eee469027c80af0751d53d",
"canvaskit/chromium/canvaskit.js.symbols": "193deaca1a1424049326d4a91ad1d88d",
"canvaskit/chromium/canvaskit.wasm": "24c77e750a7fa6d474198905249ff506",
"canvaskit/skwasm.js": "1ef3ea3a0fec4569e5d531da25f34095",
"canvaskit/skwasm.js.symbols": "0088242d10d7e7d6d2649d1fe1bda7c1",
"canvaskit/skwasm.wasm": "264db41426307cfc7fa44b95a7772109",
"canvaskit/skwasm_heavy.js": "413f5b2b2d9345f37de148e2544f584f",
"canvaskit/skwasm_heavy.js.symbols": "3c01ec03b5de6d62c34e17014d1decd3",
"canvaskit/skwasm_heavy.wasm": "8034ad26ba2485dab2fd49bdd786837b",
"favicon.png": "2704101cb06ce66e2000356a312be25c",
"flutter.js": "888483df48293866f9f41d3d9274a779",
"flutter_bootstrap.js": "0711a55f8c8b97e67b6753145b4ba499",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "c73d62f6349cd51cceab9e77ed60619b",
"/": "c73d62f6349cd51cceab9e77ed60619b",
"main.dart.js": "3fb156962f1567238db865292016e3db",
"manifest.json": "515d59b55f37fe92e188f1e0f0a5b396",
"version.json": "732a422a34282392435e74b4046ca0bb"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
