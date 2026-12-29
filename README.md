This repository contain my homepage schiessle.org.

## On first checkout

After first checkout you have to fetch the submodule with the theme:

````
git submodule update --init
````

## Deployment

Deployment is automated and needs no credentials for the web server on GitHub:

1. On every push to `main`, the GitHub Action in `.github/workflows/deploy.yml`
   builds the site with Hugo and force-pushes the generated files (the
   contents of `public/`) as a single commit to the `deploy` branch.
2. On the web server, a cron job runs `scripts/update-homepage.sh`. It fetches
   the `deploy` branch over HTTPS and checks it out directly into
   `/home/schiesbn/html`. The git data lives in `~/homepage.git`, outside the
   web root, so no `.git` folder is ever served. Files git doesn't track (like
   `~/html/_`) are left alone.

The site is built with the theme commit pinned in this repository. To publish
theme changes, update the submodule here and push:

````
git submodule update --remote
git commit -am "update theme"
git push
````

### One-time setup on the web server

1. Install the script:

   ````
   mkdir -p ~/bin
   curl -o ~/bin/update-homepage https://raw.githubusercontent.com/schiessle/schiessle.eu/main/scripts/update-homepage.sh
   chmod +x ~/bin/update-homepage
   ````

2. Move the current content of the web root aside, but keep `_`. This
   leaves `~/html` itself in place (on Uberspace it is a symlink to
   `/var/www/virtual/$USER/html`, with the right ownership and SELinux
   context). Never delete or recreate it. The trailing slash in `~/html/`
   makes `find` follow the symlink:

   ````
   mkdir ~/html.old
   find ~/html/ -mindepth 1 -maxdepth 1 ! -name _ -exec mv {} ~/html.old/ \;
   ````

3. Run the script once. This creates `~/homepage.git` and checks out the site:

   ````
   ~/bin/update-homepage
   ````

4. Check the site, then add the cron job (`crontab -e`). The script prints
   nothing on success, so cron only sends mail when something fails:

   ````
   */5 * * * * $HOME/bin/update-homepage
   ````

5. Once everything works, remove `~/html.old`. To roll back to the old setup
   instead, move its content back into `~/html`.

### Manual build (fallback)

1. cd ~/Repos/schiessle.org
2. rm -rf public
3. hugo
4. rsync -hrvz --delete --exclude=_ public/ schiesbn@schiessle.org:/home/schiesbn/html/

**Note:** Build in a separate, clean checkout to avoid putting stuff online
which was not yet committed. While the cron job is active, a manual rsync is
overwritten by the next change on the `deploy` branch.

