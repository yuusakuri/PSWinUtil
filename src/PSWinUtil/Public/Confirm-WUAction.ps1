function Confirm-WUAction {
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Message = 'Do you want to continue?',

        [ValidateNotNullOrEmpty()]
        [string]$Caption = 'Confirm',

        [ValidateSet('Yes', 'No')]
        [string]$Default = 'No'
    )

    $choices = [System.Management.Automation.Host.ChoiceDescription[]]@(
        [System.Management.Automation.Host.ChoiceDescription]::new('&Yes', 'Continue with the action.')
        [System.Management.Automation.Host.ChoiceDescription]::new('&No', 'Do not continue with the action.')
    )
    $defaultChoice = if ($Default -eq 'Yes') { 0 } else { 1 }
    (Invoke-WUHostChoicePrompt -Caption $Caption -Message $Message -Choice $choices -DefaultChoice $defaultChoice) -eq 0
}
