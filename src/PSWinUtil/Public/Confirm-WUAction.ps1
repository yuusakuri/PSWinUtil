function Confirm-WUAction {
    <#
    .SYNOPSIS
    Prompts for confirmation and returns the selected decision.

    .DESCRIPTION
    Prompts for confirmation and returns the selected decision.

    .PARAMETER Message
    Specifies the message text.

    .EXAMPLE
    Confirm-WUAction

    Prompts for confirmation and returns the selected decision.
    #>
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Message = 'Proceed? [y/N]'
    )

    $selection = Read-Host -Prompt $Message
    return $selection -in 'y', 'yes'
}
