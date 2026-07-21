foreach ( $VolumeLetter in ((Get-Volume).DriveLetter).where{ $_ } ) {

    $BitVolume = Get-BitLockerVolume -MountPoint $VolumeLetter

    switch ( $BitVolume.protectionstatus ) {
        'On' {

            Write-Output @"

    Bitlocker on drive $VolumeLetter is on.
"@

            $Bitlock = ( $BitVolume.KeyProtector).where{ $_.keyprotectortype -like "Recov*" }

            [PSCustomObject]@{
                "Drive Identifier"   = $Bitlock.KeyProtectorId.toString().Trim('{}')
                "Bitlocker Password" = $Bitlock.RecoveryPassword
            } | Format-List
        }

        'Off' {

            Write-Output @"

    Bitlocker on drive $VolumeLetter is off.
"@

        }
    } # End Switch
} # End Foreach
