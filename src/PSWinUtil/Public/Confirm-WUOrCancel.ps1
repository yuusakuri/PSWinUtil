function Confirm-WUOrCancel {
    <#
    .SYNOPSIS
    Prompts for a Yes, No, or Cancel decision.

    .DESCRIPTION
    Prompts for a Yes, No, or Cancel decision.

    .PARAMETER Message
    Specifies the message text.

    .EXAMPLE
    Confirm-WUOrCancel

    Prompts for a Yes, No, or Cancel decision.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Message = 'Proceed or cancel? [y/N]'
    )

    $choices = [System.Management.Automation.Host.ChoiceDescription[]]@('&Yes', '&No', '&Cancel')
    $choice = $Host.UI.PromptForChoice('Confirm action', $Message, $choices, 2)
    @('Yes', 'No', 'Cancel')[$choice]
}
