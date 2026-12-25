function Confirm-WUAction {
    <#
    .SYNOPSIS
    Prompts for a yes-or-no decision and returns whether the answer is yes.

    .DESCRIPTION
    Shows the host's choice prompt, the same prompt that -Confirm uses. The console shows "[Y] Yes  [N] No  [?] Help (default is "N")", accepts Y or N in either case, asks again after any other answer, and selects the default when Enter is pressed. The default is No, so an accidental Enter does not approve the action.

    The prompt fails in a session that cannot ask the user, such as one started with -NonInteractive. For a command that changes the system, prefer SupportsShouldProcess, which gives users -Confirm and -WhatIf.

    .PARAMETER Message
    Specifies the question.

    .PARAMETER Caption
    Specifies the title shown above the question.

    .PARAMETER Default
    Specifies the answer selected when Enter is pressed: Yes or No. The default is No.

    .EXAMPLE
    if (Confirm-WUAction -Message 'Remove the cache?') { Remove-Item -LiteralPath $cache -Recurse }

    Removes the cache only when the user answers Y.

    .EXAMPLE
    Confirm-WUAction -Message 'Open the log?' -Default Yes

    Returns $true when the user answers Y or presses Enter.

    .INPUTS
    None

    .OUTPUTS
    System.Boolean
    #>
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
