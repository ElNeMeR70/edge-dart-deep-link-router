library edge_dart_deep_link_router;

Map<String, String>? matchRoute(String pattern, String path) {
  final pSeg = pattern.split('/'), uSeg = path.split('/');
  if (pSeg.length != uSeg.length) return null;
  final out = <String, String>{};
  for (var i = 0; i < pSeg.length; i++) {
    if (pSeg[i].startsWith(':')) out[pSeg[i].substring(1)] = uSeg[i];
    else if (pSeg[i] != uSeg[i]) return null;
  }
  return out;
}
