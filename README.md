# InfaFS tweaks

APT repository for my jailbreak tweaks. Add this source in Sileo:

    https://infafs.github.io/tweaks/

## How it works
`.github/workflows/publish.yml` downloads every `.deb` published in the releases of the
projects in `sources.txt`, builds the package index with `build.sh` and deploys it to
GitHub Pages. It runs daily, on every push and on demand from the Actions tab.

To add a tweak, append its GitHub repository to `sources.txt` and add its depiction and
icon under `static/`.

## License
[MIT](LICENSE). Each package has its own license.
