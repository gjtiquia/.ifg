# git ssh clone template
git clone git@github.com:gjtiquia/[your-repo-name]

# git clone specific branch
git clone [repo] -b [branch]

# git add remote
git remote add origin git@github.com:gjtiquia/[your-repo-name].git

# git update remote
git remote set-url origin git@github.com:gjtiquia/[your-repo-name].git

# check github ssh auth status
ssh -T git@github.com

# set git user.name
git config user.name "GJ Tiquia"

# set git user.email
git config user.email "gjtiquia@gmail.com"

# main branch instead of master
git config --global init.defaultBranch main

# editor 
# (eg. when doing git commit with no args)
git config --global core.editor "nvim"

# merge tool 
git config --global merge.tool nvimdiff

# prevent .orig files after resolving conflicts
git config --global mergetool.keepBackup false

# diff tool
git config --global diff.tool nvimdiff

# merge on pull
git config pull.rebase false

# rebase on pull
git config pull.rebase true

# fast-forward only on pull
git config pull.ff only

# unstaged changes
git diff

# staged changes
git diff --staged

# difftool (accepts same args as git diff)
# use to see stuff like side by side diffs
git difftool

# move git pointer
# https://stackoverflow.com/questions/5471174/move-branch-pointer-to-different-commit-without-checkout
git branch --force [branch-name] [new-tip-commit]

# delete everything in repo
git rm -r *

# create a worktree at <path> checking out existing <branch>
# this will automatically create a dir at <path>
# eg. git worktree add ../project-at-some-branch some-branch
git worktree add [path] [branch]

# list of worktrees
git worktree list

# delete worktree dir and worktree
# (run this first:) rm -rf [path]
git worktree prune

# for when you f- up git attributes
git add --renormalize .

# for when you change remote url and need to reupload LFS objects
git lfs push --all origin

# find deleted file from git
# --diff-filter=D means deleted
git log --all --diff-filter=D -- "**/*search-term*"

# grep git tracked files
# ignores .git and ignored files => faster than standard grep
git grep "search-term"

# set commit date to now
# https://stackoverflow.com/questions/9110310/update-git-commit-author-date-when-amending
git commit --amend --date=now --no-edit

# create new repo in github (interactively)
gh repo create
