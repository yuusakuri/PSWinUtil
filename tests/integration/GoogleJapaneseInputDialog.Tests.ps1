$runGoogleInputIntegration = $env:PSWINUTIL_RUN_GOOGLE_INPUT_INTEGRATION -eq '1'

Describe 'Google Japanese Input properties' -Skip:(-not $runGoogleInputIntegration) {
    BeforeAll {
        . (Join-Path $PSScriptRoot '../UnitTestBootstrap.ps1')
        Add-Type -AssemblyName UIAutomationClient, UIAutomationTypes

        function Get-DialogSelections {
            param([string]$Program)

            $tool = Start-Process -FilePath $Program -WorkingDirectory (Split-Path -Parent $Program) -ArgumentList '--mode=config_dialog' -PassThru
            try {
                $comboBoxType = [Windows.Automation.PropertyCondition]::new(
                    [Windows.Automation.AutomationElement]::ControlTypeProperty,
                    [Windows.Automation.ControlType]::ComboBox
                )
                $deadline = [DateTime]::UtcNow.AddSeconds(45)
                do {
                    $tool.Refresh()
                    if ($tool.HasExited) { throw "Google Japanese Input Properties exited with code $($tool.ExitCode)." }
                    if ($tool.MainWindowHandle -ne 0) {
                        $window = [Windows.Automation.AutomationElement]::FromHandle($tool.MainWindowHandle)
                        $choices = @{}
                        foreach ($control in $window.FindAll([Windows.Automation.TreeScope]::Descendants, $comboBoxType)) {
                            $id = ($control.Current.AutomationId -split '\.')[-1]
                            if ($id -notin 'spaceCharacterFormComboBox', 'keymapSettingComboBox') { continue }
                            $pattern = $null
                            if ($control.TryGetCurrentPattern([Windows.Automation.SelectionPattern]::Pattern, [ref]$pattern)) {
                                $choices[$id] = ($pattern.Current.GetSelection() | ForEach-Object { $_.Current.Name }) -join ', '
                            }
                            if (-not $choices[$id] -and $control.TryGetCurrentPattern([Windows.Automation.ValuePattern]::Pattern, [ref]$pattern)) {
                                $choices[$id] = $pattern.Current.Value
                            }
                        }
                        if ($choices.spaceCharacterFormComboBox -and $choices.keymapSettingComboBox) { return $choices }
                    }
                    Start-Sleep -Milliseconds 300
                } while ([DateTime]::UtcNow -lt $deadline)
                throw "Google Japanese Input Properties did not expose the space and keymap controls. Window: $($tool.MainWindowTitle)"
            } finally {
                if (-not $tool.HasExited -and $tool.CloseMainWindow()) { [void]$tool.WaitForExit(5000) }
            }
        }
    }

    It 'reloads the new space width and keymap in the vendor properties dialog' {
        $programDir = Join-Path ([Environment]::GetEnvironmentVariable('ProgramFiles(x86)')) 'Google/Google Japanese Input'
        $program = Join-Path $programDir 'GoogleIMEJaTool.exe'
        $profileDir = Join-Path $env:USERPROFILE 'AppData/LocalLow/Google/Google Japanese Input'
        if (Test-Path -LiteralPath $profileDir) {
            throw 'Run the properties test in a disposable profile without existing Google Japanese Input data.'
        }
        $program | Should -Exist
        [IO.Directory]::CreateDirectory($profileDir) | Out-Null
        [IO.File]::WriteAllBytes((Join-Path $profileDir 'config1.db'), [byte[]]@(0xf8, 2, 1, 0xc8, 2, 1))
        $fullWidthJapanese = [string][char]0x5168 + [char]0x89d2
        $halfWidthJapanese = [string][char]0x534a + [char]0x89d2

        $before = Get-DialogSelections -Program $program
        $before.spaceCharacterFormComboBox | Should -BeIn @('Fullwidth', $fullWidthJapanese)
        $before.keymapSettingComboBox | Should -BeExactly 'ATOK'

        Set-WUGoogleJapaneseInputHalfWidthSpace -Mode HalfWidth -StopConverter -Confirm:$false
        Set-WUGoogleJapaneseInputKeymap -Keymap MsIme -StopConverter -Confirm:$false

        $after = Get-DialogSelections -Program $program
        $after.spaceCharacterFormComboBox | Should -BeIn @('Halfwidth', $halfWidthJapanese)
        $after.keymapSettingComboBox | Should -BeExactly 'MS-IME'
    }
}
