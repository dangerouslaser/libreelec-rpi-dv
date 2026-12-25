# LibreELEC — look Hades 3.0 (skin seul) sur notre Kodi 22.0rc2

## Objet
Porter **uniquement l'habillage** de LibreELEC-Hades 3.0
(https://github.com/hadesdevls/LibreELEC-Hades, tag v3.0) sur notre image
LibreELEC 12.95.1 (LE13 beta1, Pi 5 arm64) qui tourne sous Kodi **22.0rc2-Piers**
(xbmc.gui 5.18.0), sans les patchs Kodi du fork (x86, 1 001 patchs uniques).

Livrable : `skin.hades-1.0.0-look.tgz` = addon Kodi `skin.hades` 1.0.0.

## Ce que contient le skin
- Base : l'Estuary de notre Kodi 22.0rc2 (`.noinstall/skin.estuary` du build).
- Overlay Hades : 108 XML + colors + playlists + media/hades/*.png (polices Jost + icône).
- Chaînes : Hades ajoute ~335 chaînes à Estuary (IDs 51xxx/6xxxx, absentes de notre
  Kodi). Elles sont **remappées** dans la plage locale du skin (31xxx, 31708→31999) et
  les références XML réécrites (`$ADDON[skin.estuary N]` → `$LOCALIZE[N']`).
  43 IDs sans texte trouvé restent non mappés : uniquement dans du code mort
  (Variables du player info Hades, DialogHadesCompare, 2 sous-labels de Settings retirés).

## Ce qui a été retiré (fonctions absentes de notre Kodi)
- OSD vidéo : bouton analyseur (`PlayerControl(HadesScopes)`), sortie Dolby Vision
  (`HadesDVOutput`), commentaire Blu-ray (Player.Process(disccommentary)).
- Réglages 3D OSD : "échanger les yeux" et "profondeur" (`StereoSwapEyes`,
  `StereoPictureDepth`, `System.StereoEyesSwapped`).
- Menu arrêt : Reboot to Windows / autre système.
- Dialogue recherche (1107) : les 2 entrées de la recherche Hades multi-addons
  (`Skin.HadesHome(...)`) ; il reste recherche library, add-ons, YouTube.
- Réglages : tuiles "checkup" (`service.libreelec.settings,check`, chaîne absente de
  notre addon) et "Hades in your browser" ; tuile "LibreELEC Hades" → "LibreELEC".
- Réglages skin : bouton `Skin.HadesHome(edit)` (onglet Main menu items) supprimé ;
  le bouton d'accueil "Show a folder of an add-on on Home" devient "Skin settings"
  (`ActivateWindow(skinsettings)`).
- Home : noms de fenêtres Hades (`hadesprojector`, `hadespicture`, `hadesscopes`) retirés
  des conditions ; includes `HadesOsdInsetUp/Down` définis en no-op ; ré-inclusion de
  `Includes_PlayerProcessInfo.xml` (touche O → dialogue d'infos standard, fonctionnel).
- String 63700/63702 retirés du label2 de la tuile Système.

## Vérifié sur le Pi (192.168.10.182)
- skin chargé (log : load skin from /storage/.kodi/addons/skin.hades, 0 erreur/invalid).
- captures : Accueil, Réglages, Réglages skin, Interface, Add-ons, OSD lecture, infos player (O).
- Réversible : Settings.SetSettingValue lookandfeel.skin = skin.estuary puis restart kodi.

## Installation / revert
```bash
ssh -i ~/.ssh/id_ed25519_kitt root@192.168.10.182
cd /storage/.kodi/addons && tar xzf skin.hades-1.0.0-look.tgz
# activer l'addon (une fois) puis redémarrer kodi
curl -s -X POST -H 'Content-Type: application/json' -d '{"jsonrpc":"2.0","id":1,"method":"Addons.SetAddonEnabled","params":{"addonid":"skin.hades","enabled":true}}' http://127.0.0.1:8080/jsonrpc
curl -s -X POST -H 'Content-Type: application/json' -d '{"jsonrpc":"2.0","id":1,"method":"Settings.SetSettingValue","params":{"setting":"lookandfeel.skin","value":"skin.hades"}}' http://127.0.0.1:8080/jsonrpc
systemctl restart kodi
```
Revert : remettre `lookandfeel.skin` = `skin.estuary` + `systemctl restart kodi`.

## Scripts (build/)
- `extract_all.py`, `extract_overlay.py` : moisson des chaînes depuis les patchs du dépôt Hades.
- `build_strings.py` : table de chaînes + remap + génération des 75 langues.
- `rewrite_xml.py`, `prune3.py`, `fix2.py`, `fix_settings.py`, `validate.py` : réécriture,
  élagage, contrôles (XML, includes, variables).
