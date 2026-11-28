cask "camirror" do
  version "1.1"
  sha256 "68662817a40766e1eeca0354c29170d3d96f6ebb699dae304ba70e43f6b97ed1"

  url "https://github.com/rmazann/CaMirror/releases/download/v#{version}/CaMirror-#{version}.zip"
  name "CaMirror"
  desc "Menu bar virtual camera to freeze, loop, hide, replace or mirror your video"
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
