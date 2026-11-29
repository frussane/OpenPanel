{* Client area output for OpenPanel services. The link runs openpanel_ServiceSingleSignOn() when clicked, the form runs openpanel_unblockIp(). *}
<div class="openpanel-clientarea text-center">
    <a href="{$openpanelLoginUrl|escape:'html'}" class="btn btn-primary" target="_blank" rel="noopener">
        <i class="fas fa-sign-in-alt"></i> {$openpanelLoginLabel|escape:'html'}
    </a>
</div>

{if $openpanelUnblockEnabled}
<div class="openpanel-unblock card mt-4">
    <div class="card-body">
        <h3 class="card-title h5"><i class="fas fa-shield-alt"></i> Firewall IP unblock</h3>
        <p class="text-muted">Can't reach your website, email or control panel? Your IP address may have been blocked by the server firewall after failed logins. Check it and remove the block here.</p>

        {if $openpanelUnblockResult}
        <div class="alert alert-{$openpanelUnblockResult.type|escape:'html'}">
            {$openpanelUnblockResult.message|escape:'html'}
            {if $openpanelUnblockResult.reason}
            <br><small><strong>Reason:</strong> <code>{$openpanelUnblockResult.reason|escape:'html'}</code></small>
            {/if}
        </div>
        {/if}

        <form method="post" action="{$openpanelUnblockUrl|escape:'html'}">
            <input type="hidden" name="token" value="{$openpanelUnblockToken|escape:'html'}">
            <div class="input-group">
                <input type="text" name="unblock_ip" class="form-control" value="{$openpanelUnblockIp|escape:'html'}" placeholder="IP address" required maxlength="45" aria-label="IP address">
                <div class="input-group-append">
                    <button type="submit" class="btn btn-default btn-outline-secondary">
                        <i class="fas fa-unlock"></i> Check and unblock
                    </button>
                </div>
            </div>
            <small class="form-text text-muted">Your current IP address is filled in. You can enter another one, for example your office or home connection.</small>
        </form>
    </div>
</div>
{/if}
