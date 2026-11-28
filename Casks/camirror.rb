cask "camirror" do
  version "1.0"
  sha256 "5351f47354c9a1ff327581e403f633b928d40402bf2e2c519176f24bdcc29c5c"

  url "https://github.com/rmazann/CaMirror/releases/download/v#{version}/CaMirror-#{version}.zip"
  name "CaMirror"
  desc "Menu bar virtual camera to freeze, loop, hide or mirror your video"
  homepage "https://github.com/rmazann/CaMirror"

  depends_on macos: ">= :sonoma"

  app "CaMirror.app"

  uninstall quit: "com.ramazantutar.camirror"

  zap trash: [
    "~/Library/Containers/com.ramazantutar.camirror",
    "~/Library/Group Containers/R6CZZ8MV6P.com.ramazantutar.camirror",
  ]

  caveats <<~EOS
    On first launch, approve "CaMirror Camera" in
      System Settings › General › Login Items & Extensions › Camera Extensions
    then choose "CaMirror Camera" as the camera in your video app.

    To remove the virtual camera before uninstalling, open CaMirror,
    choose "Open CaMirror…" and click "Uninstall".
  EOS
end
