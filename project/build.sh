git pull
# DEFINE PATH
dir1=${PWD}

# START FRESH
rm -rf _site;

# BUILD WEBSITE
quarto render

# CLEAN UP 
cd _site; for i in $(find  ./ -name .DS_Store); do rm $i; done; cd "$dir1"

# SET CORRECT PERMISSIONS FOR ALL FILES 
for i in $(find _site -type f); do chmod 644 $i; done
for i in $(find _site -type d); do chmod 755 $i; done

# GITHUB SYNC
""printf 'Would you like to push to GITHUB? (y/n)? '
read answer
if [ "$answer" != "${answer#[Yy]}" ] ;then 

    git config http.postBuffer 20242880000

    # PULL CLOUD REPO TO LOCAL
    git pull 

    # SYNC TO LOCAL REPO TO CLOUD 
    read -p 'ENTER MESSAGE: ' message
    echo "commit message = "$message; 
    git add ./; 
    # MAIN BRANCH
    git commit -m "$message"; 

    # PUSH NON-MAIN BRANCH
    git push  -u origin w05-draft

    # PUSH MAIN BRANCH
    git push

else
    echo NOT PUSHING TO GTIHUB!
fi






# domain setting
REMOTE_USER="gseaivzfgk"
REMOTE_HOST="pchuen.georgetown.domains"
REMOTE_PATH="public_html/project/" 
SSH_PORT="22" #

# PUSH WEBSITE TO GU DOMAINS 
printf 'Would you like to push the website: (y/n)? '
read -r answer
if [ "$answer" != "${answer#[Yy]}" ]; then

    if [ "$REMOTE_USER" = "your_username" ]; then
        echo "ERROR: fill in REMOTE_USER, REMOTE_HOST and REMOTE_PATH at the top of build-and-deploy.sh"
        exit 1
    fi

    echo ">>> Pushing _site to $REMOTE_USER@$REMOTE_HOST:$REMOTE_PATH"
    if [ -z "$SSH_PORT" ] || [ "$SSH_PORT" = "22" ]; then
        rsync -avz --delete _site/ "$REMOTE_USER@$REMOTE_HOST:$REMOTE_PATH"
    else
        rsync -avz --delete --rsh="ssh -p $SSH_PORT" _site/ "$REMOTE_USER@$REMOTE_HOST:$REMOTE_PATH"
    fi

else
    echo "not pushing"
fi