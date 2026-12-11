revpi-config(1)

; SPDX-License-Identifier: GPL-2.0-or-later

; SPDX-FileCopyrightText: 2016-2026 KUNBUS GmbH

# NAME

revpi-config - enable and disable features on a RevPi

# SYNOPSIS

*revpi-config* *enable* _feature_ [_feature_ ...]++
*revpi-config* *disable* _feature_ [_feature_ ...]++
*revpi-config* *status* _feature_ [_feature_ ...]++
*revpi-config* *available* _feature_ [_feature_ ...]++
*revpi-config* *availstat* _feature_ [_feature_ ...]

# DESCRIPTION

*revpi-config* allows enabling and disabling specific settings in
/boot/firmware/config.txt as well as systemd services on a RevPi. It also allows
querying the status (whether enabled) and availability (whether installed) of
each feature. The availability and status of a feature can also be queried
simultaneously using the *availstat* command.

Several features can be given at once. They are processed in the given order.

*enable* and *disable* need root privileges.

*enable* and *disable* do not change anything for a feature that is not
available on the device. They print 1 for it and write a message to standard
error. As an exception, *disable* still removes leftover lines of
*revpi-con-can* and *external-antenna* from /boot/firmware/config.txt.

Revolution Pi is a set of IoT products based on the Raspberry Pi and geared
towards industrial usage.

# OUTPUT

For each feature, one number followed by a space is written to standard output.
The line is terminated by a newline after the last feature.

*status*
	1 if the feature is enabled, 0 if not.

*available*
	1 if the feature is available on the device, 0 if not.

*availstat*
	2 if the feature is not available, 1 if it is available and enabled, 0 if
	it is available but not enabled.

*enable*, *disable*
	0 on success, otherwise a non-zero error code, e.g. the exit status of
	systemctl(1) or dtoverlay(1), or 1 if /boot/firmware/config.txt cannot be
	written.

# EXIT STATUS

*0*
	The command was processed, even if single features failed. Check the
	output for the result of each feature.

*1*
	The board revision code could not be read while it was needed. The output
	stops at the feature that needed it.

If the command or a feature name is not known, a usage message is written to
standard output and the exit status is 0.

# SIGNALS

A feature is never interrupted halfway, because that could leave the system in
an inconsistent state, e.g. a service enabled but not started.

*SIGINT* (Ctrl+C)
	Programs started by *revpi-config* ignore it. The current feature is
	completed, the remaining features are skipped and *revpi-config*
	terminates by SIGINT. A password prompt of polkit can still be cancelled;
	the step that needed it then fails.

*SIGPIPE*
	If standard output or standard error is closed, e.g. the reading end of a
	pipe, further output is discarded. The current feature is completed, the
	remaining features are skipped and *revpi-config* terminates by SIGPIPE.

# SUPPORTED FEATURES

## gui

Boot to the graphical desktop versus the text console. (Default is the
text console.)

## revpi-con-can

Enable CON CAN device tree overlay for the RevPi Connect. Only available on
a RevPi Connect with a CM3 or CM4S module (Connect, Connect+, Connect S and
Connect SE), not on the RevPi Connect 4 or 5. (Default is disabled.)

## var-log.mount

Store logs on a tmpfs-backed directory to reduce eMMC wear and free up disk
space. Requires a reboot! Logs will always be empty after a reboot, so the
ability to debug crashes is lost. The total size of the directory is capped at
50 MByte. It is recommended to disable swap as well because tmpfs is swappable.
(Default is to not use a tmpfs but store logs directly on the eMMC.)

## dphys-swapfile

Use swap. Disabling it reduces eMMC wear and frees up disk space. (Default is
disabled.)

## teamviewer-revpi

Start TeamViewer remote access service. (Default is disabled.)

## pimodbus-client

Start Revolution Pi Modbus client. (Default is disabled.)

## pimodbus-server

Start Revolution Pi Modbus server. (Default is disabled.)

## systemd-timesyncd

Start NTP daemon. If there is no Internet connectivity, no GPS/DCF77 receiver
and no NTP server on the LAN, it is recommendable to disable it. This avoids
continuous polling of the \*.debian.pool.ntp.org servers and error messages
caused by their unreachability. (Default is enabled.)

## ssh

Start SSH daemon. By disabling it, remote login is prevented and the attack
surface thus reduced. (Default is enabled.)

## logi-rts

Start logi.RTS PLC runtime system. (Default is disabled.)

## nodered

Start Node-RED runtime system. (Default is disabled.)

## noderedrevpinodes-server

Start daemon to bridge between Node-RED and piControl. (Default is disabled.)

## revpipyload

Start daemon to load and monitor a RevPiModIO application, serve the piControl
process image to RevPiNetIO, serve a configuration GUI and publish IO values via
MQTT. (Default is disabled.)

## avahi

Avahi is a system which facilitates service discovery on a local network via the
mDNS/DNS-SD protocol. This enables you to plug your computer into a network and
instantly be able to view other Revolution Pi's (this is also branded as
"Bonjour" and sometimes "Zeroconf").

## bluetooth

Enable built-in Bluetooth interface using rfkill(8). (Default is enabled.)

## ieee80211

Enable built-in WLAN interface using rfkill(8). (Default is enabled.)

## external-antenna

Controls the use of the external antenna on a Revolution Pi with a CM4 or CM5
module with WLAN. After activating this option, the external antenna is used.
When this option is deactivated, the module falls back to the internal antenna
by default.

# FILES

_/boot/firmware/config.txt_
	Boot configuration, changed by *revpi-con-can* and *external-antenna*.

# SEE ALSO

For more information on Revolution Pi visit https://revolutionpi.com
