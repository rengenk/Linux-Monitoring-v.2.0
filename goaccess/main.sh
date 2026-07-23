#!/bin/bash

. err.sh

rm -rf report.html
touch report.html
goaccess ../04/*.log --log-format=COMBINED > report.html
