#!/bin/sh
# Speak one sentence through sd_kanti using the Speech Dispatcher stdin/stdout protocol.
printf 'INIT\nSPEAK\nYour coffee is ready.\n.\nQUIT\n' | ./sd_kanti
