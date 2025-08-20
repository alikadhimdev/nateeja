bool isSvg(String imageUrl) {
  return imageUrl.toLowerCase().endsWith('.svg');
}

bool isNetwork(String imagesUrl) {
  return imagesUrl.startsWith('http://') ||
      imagesUrl.startsWith('https://') && imagesUrl.endsWith("png") ||
      imagesUrl.endsWith("jpg") ||
      imagesUrl.endsWith("jpeg") ||
      imagesUrl.endsWith("gif");
}

bool isAssets(String imageUrl) {
  return !isAssets(imageUrl);
}
