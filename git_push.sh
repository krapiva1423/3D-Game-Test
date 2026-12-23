#!/bin/bash

git add .
echo Commit message: 
read commit_name
git commit -m "$commit_name"
git push
