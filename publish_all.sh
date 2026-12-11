#!/bin/bash
#
# A script to run and publish the full MetPy Book.
#
# By: Kevin Goebbert
#

# Create Full Jupyter Book as HTML
BASE_URL="/metpy_thebook" jupyter book build --html --execute

# Publish Webpage via ghp
ghp-import -n -p -f _build/html

# Create Latex PDF version of book
myst build --execute --pdf
