#!/bin/bash

git add .
read commit_name
git commit -m "$commit_name"
git push
