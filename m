Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9BA606A680
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 11:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wy+tFdIE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2e5u3tF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VgXwoJRzCbzkceRjy3grurYWNiU49YBePg8W7cJtuNo=; b=Wy+tFdIEJSENFH0aG/F7qnClPX
	o323t/xHAixv8+GYlL+0kiGzP+M2Ar0h4NO5eVFeSQrCvgALDkKSCqgeLFiqNdVD05TFkPRGXR42+
	YGJ3uHRtaFqAG1Ky/sWndiJj8+4MTXEn8fH5jPMHh2Qb+RYoCf6r/dD54dpg81i/BEG7guCH8elrE
	2y+Vb62nboW20jyboSF0J5dnWLKNs49nrxSyrsf4PWfwaiAzkk7gcnF1/EiOVTa+/JxCXNjyTV1k1
	zFmDawmQsWfyC0Kxr3nKFSy22tK2GH8ZCwdwWhE25+cXDMNHmId7trfY7AXpWhkp7uH/srmU7qwmR
	x/Qxqb4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xci50-00000004m9e-1iEV;
	Sun, 13 Dec 2026 11:49:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xci4y-00000004m9I-01CD;
	Sun, 13 Dec 2026 11:49:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A77260E89;
	Sun, 13 Dec 2026 11:49:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6331F00936;
	Sun, 13 Dec 2026 11:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162562;
	bh=VgXwoJRzCbzkceRjy3grurYWNiU49YBePg8W7cJtuNo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=L2e5u3tF7ZZtA0GRiUOj/hZndASfzQYugiOv81WDGua+MwqgHSOIae0rAkjPF9mZk
	 aah88LgcC/zpGQxSZJ0MXVa6wehlQeBoxICUUdm262k7IS5WPRCNHc4Kc0afaeYbp4
	 nONQJpdWoaNQMfjlWhzAS2hqZQ5Brq5Zps7n2+mKI8CuObEP9C4T4e/Mo1Zka8Juab
	 OC57qL1qkaXMUuQsJ7qks3fjI3e1ZmpBXfNtTMoWYn8SB1JjVdn9z55+lFqbg7nxkk
	 dA7XPvXHcxn4MNVgpgFdORqOprU2ZMSV65/dHeKAknRiYvKRyAsbST7+pYN2Yor6mv
	 7JJsoXi81WyNw==
Subject: Re: [PATCH net-next v15 1/6] net: wwan: t9xx: Add PCIe core
From: netdev-bot+sashiko@kernel.org
To: jackbb_wu@compal.com
Cc: loic.poulain@oss.qualcomm.com, ryazanov.s.a@gmail.com,
 johannes@sipsolutions.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, wen-zhi.huang@mediatek.com,
 shi-wei.yeh@mediatek.com, Minano.tseng@mediatek.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, robert_yu@compal.com, Jeff_Chang@compal.com,
 edumazet@kernel.org, linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-doc@vger.kernel.org
Date: Sun, 13 Dec 2026 11:49:21 +0000
Message-ID: <179716256100.3136.12745445285474856971@kernel.org>
In-Reply-To: <20261209-t9xx_driver_v1-v15-1-14d1ca382e75@compal.com>
References: <20261209-t9xx_driver_v1-v15-1-14d1ca382e75@compal.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mtk_pci_remove() (drivers/net/wwan/t9xx/pcie/mtk_pci.c) sends
  config requests to the endpoint too early after a reset.
- [Medium] On the MHCCIF doorbell path, mtk_pci_remove() waits only
  MTK_MHCCIF_RESET_POLLS × 20 ms (about 3 s) for PCI_COMMAND.MEMORY to…
- [Medium] net: wwan: t9xx: mtk_pci_remove() clobbers saved BARs if
  already reset
- [Low] The probe error path in mtk_pci_probe() (label disable_atr,
  drivers/net/wwan/t9xx/pcie/mtk_pci.c) releases the low-power hold in…
- [Low] net: wwan: t9xx: mtk_pci_remove() poll loop ignores device
  disconnect

--

net: wwan: t9xx: Add PCIe core

This adds the PCIe core of the MediaTek T9xx 5G WWAN modem driver. It
covers probe and removal, MSI-X setup, the MHCCIF doorbell and event
channels, and the register access helpers. Removal resets the modem
through ACPI MRST._RST, or through an MHCCIF reset doorbell if that is
not available, then waits for the reset and restores config space.
Shutdown runs the same path on a kexec reboot.

> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_pci.c b/drivers/net/wwan/t9xx/pcie/mtk_pci.c
> new file mode 100644
> index 0000000000000..84f81630b8198
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_pci.c

[ ... ]

> +static void mtk_pci_hold_active(struct mtk_md_dev *mdev)
> +{
> +	struct mtk_pci_priv *priv = mdev->hw_priv;
> +	u32 val;
> +
> +	val = mtk_pci_mac_read32(priv, REG_PCIE_MISC_CTRL);
> +	mtk_pci_mac_write32(priv, REG_PCIE_MISC_CTRL, val | MTK_FORCE_MAC_ACTIVE);
> +	mtk_pci_mac_write32(priv, REG_DIS_ASPM_LOWPWR_SET_0, MTK_DIS_LOWPWR_L1);

[ ... ]

> +static int mtk_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
> +{

[ ... ]

> +free_irq:
> +	mtk_pci_free_irq(mdev);
> +free_mhccif:
> +	mtk_mhccif_exit(mdev);
> +	pci_free_irq_vectors(pdev);
> +	priv->irq_cnt = 0;
> +disable_atr:
> +	mtk_pci_atr_disable(priv);
> +	mtk_pci_mac_write32(priv, REG_PCIE_MISC_CTRL,
> +			    mtk_pci_mac_read32(priv, REG_PCIE_MISC_CTRL) & ~MTK_FORCE_MAC_ACTIVE);
> +	mtk_pci_mac_write32(priv, REG_DIS_ASPM_LOWPWR_CLR_0, MTK_DIS_LOWPWR_L1);

[Severity: Low]
Should this error path release the hold in the reverse of the order
mtk_pci_hold_active() takes it?

Here MTK_FORCE_MAC_ACTIVE is cleared first. The MTK_DIS_LOWPWR_L1 release
follows as a second posted write, with no read-back between the two.

The commit message says "a device in low power loses MMIO writes". If
dropping force-active lets the MAC start entering low power before the
REG_DIS_ASPM_LOWPWR_CLR_0 write lands, could the L1 disable stay set?

ASPM L1 would then stay disabled until the next platform reset, which
doesn't match "A failed probe releases the hold". Would it help to clear
the L1 disable first, flush it with a read, and only then clear
MTK_FORCE_MAC_ACTIVE?

> +log_err:
> +	dev_err(dev, "Failed to probe device, ret=%d\n", ret);
> +
> +	return ret;
> +}
> +
> +/* Probe enabled memory decoding and only a reset of the endpoint clears
> + * it again, so the bit reading back clear means the device has been
> + * reset and answers config requests.  A dead link reads all-ones.
> + */
> +static bool mtk_pci_reset_seen(struct pci_dev *pdev)
> +{
> +	u16 cmd;
> +
> +	pci_read_config_word(pdev, PCI_COMMAND, &cmd);
> +	return !PCI_POSSIBLE_ERROR(cmd) && !(cmd & PCI_COMMAND_MEMORY);
> +}

[Severity: Medium]
Can this overwrite a good saved state if the endpoint has already reset
by itself before remove() runs?

mtk_pci_link_check() only reads the Vendor ID through
pci_device_is_present(). If the modem went through a watchdog or PMIC
reset while bound and the link stayed up below a non-hotplug port, it
still answers config reads, but with BAR0..BAR5 and PCI_COMMAND back
at their power-on zeroes.

pci_save_state() then replaces pdev->saved_config_space, which still
holds the BARs assigned at enumeration, with those zeroes. After the
reset, mtk_pci_reset_seen() finds PCI_COMMAND_MEMORY clear on the
first poll, since it was never set again, and pci_restore_state()
writes the zeroed BARs back. On the doorbell path the MHCCIF write
through BAR2/3 does not even reach the device, as memory decoding is
off, yet the restore still runs.

On the next bind pcim_enable_device() only sets PCI_COMMAND_MEMORY; it
does not program the BAR registers from pdev->resource[]. The new
driver maps the assigned addresses while the device decodes none of
them, and it stays unreachable until a remove and rescan or a reboot.

mtk_pci_reset_seen() already treats a clear PCI_COMMAND_MEMORY as the
sign of power-on defaults. Should pci_save_state() be skipped when it
returns true here, so the copy saved while the device was configured
is kept?

[ ... ]

> +static void mtk_pci_remove(struct pci_dev *pdev)
> +{

[ ... ]

> +	ret = mtk_pci_pldr(mdev);
> +	if (!ret) {

[ ... ]

> +	} else if (mtk_pci_link_check(mdev)) {
> +		if (ret == -ENODEV)
> +			dev_info(dev, "no MRST._RST, trying MHCCIF reset\n");
> +		else
> +			dev_warn(dev, "PLDR failed (%d), trying MHCCIF reset\n", ret);
> +		mtk_pci_send_ext_evt(mdev, DEV_EVT_H2D_DEVICE_RESET);
> +		polls = MTK_MHCCIF_RESET_POLLS;
> +	} else {

[ ... ]

> +	start = jiffies;
> +	end = start + msecs_to_jiffies(MTK_RESET_READY_MAX_MS);
> +	for (i = 0; i < polls && !mtk_pci_reset_seen(pdev); i++)
> +		msleep(MTK_PLDR_READY_POLL_MS);

[Severity: Low]
Can this loop keep sleeping after pciehp has marked the device
disconnected?

Neither reset is bracketed with pci_hp_ignore_link_change(), so below a
hotplug-capable port the link drop makes pciehp run
pciehp_unconfigure_device(). That marks pdev with
pci_channel_io_perm_failure through pci_dev_set_disconnected() before
it blocks on the device lock held around mtk_pci_remove(), and the
marking is permanent for this pci_dev.

>From then on pci_read_config_word() returns 0xffff without touching the
hardware, so mtk_pci_reset_seen() can never return true. The
pci_dev_is_disconnected() check after mtk_pci_pldr() only catches a
disconnect that has already happened, and the doorbell path has no
check at all. There the firmware resets the endpoint asynchronously,
so the disconnect normally arrives while this loop is running.

The loop then sleeps through every remaining poll, about 1 s after
MRST._RST or 3 s after the doorbell, with the device lock held. That
delays the unbind, a kexec shutdown and the pciehp re-enumeration, and
it ends with the "device not back" warning for a device that pciehp
is already removing.

mtk_pci_reset_pending() already checks pci_dev_is_disconnected(), as
pci_dev_wait() does in the PCI core. Would it make sense to stop this
loop on pci_dev_is_disconnected(pdev) as well, and to return without
the warning in that case, as the MRST._RST branch already does?

[Severity: Medium]
Is a settle delay missing between the link coming back up and the first
config request here?

After MRST._RST or the DEV_EVT_H2D_DEVICE_RESET doorbell, this loop
polls PCI_COMMAND every 20 ms through mtk_pci_reset_seen(). The
pci_restore_state() below runs on the first read that shows
PCI_COMMAND_MEMORY clear.

PCIe Base Spec 6.6.1 requires software to wait before it sends a config
request to the device. The wait is at least 100 ms, or the device's
d3cold_delay, after a Conventional Reset, or after link training
completes on ports faster than 5 GT/s. The PCI core does this before it
starts polling:

drivers/pci/pci.c:pci_bridge_wait_for_secondary_bus() {
    ...
	if (!pcie_wait_for_link_delay(dev, true, delay)) {
		/* Did not train, no need to wait any further */
    ...
	return pci_dev_wait(child, reset_type,
			    PCIE_RESET_READY_POLL_MS - delay);
}

That function is not exported, and this path has no equivalent delay. On
the doorbell path the firmware resets the endpoint asynchronously, so a
20 ms poll can land well inside that window.

Could this cause completion timeouts, which some root complexes report
as AER errors? Could pci_restore_state() also write the BARs, the PCIe
capability (ASPM/L1SS), MSI-X control and the AER/ACS registers into a
function that is not yet required to accept them? If so, the next driver
to bind would find unprogrammed BARs.

> +	/* Keep waiting, up to 60 s in total, while the device does not
> +	 * answer config requests and its link is up.
> +	 */
> +	while (time_before(jiffies, end) && mtk_pci_reset_pending(pdev))
> +		msleep(MTK_PLDR_READY_POLL_MS);
> +	if (!mtk_pci_reset_seen(pdev)) {
> +		dev_warn(dev, "device not back %u ms after reset, config space not restored\n",
> +			 jiffies_to_msecs(jiffies - start));
> +		return;
> +	}

[Severity: Medium]
On the doorbell path, what happens if the firmware accepts
DEV_EVT_H2D_DEVICE_RESET but resets the endpoint after this window has
passed?

mtk_pci_send_ext_evt() only rings a doorbell, and the firmware decides
when the endpoint resets. Until it does, config reads succeed with
PCI_COMMAND_MEMORY still set. mtk_pci_reset_pending() therefore returns
false, and the wait is bounded by MTK_MHCCIF_RESET_POLLS * 20 ms, about
3 s.

If the reset lands later than that, remove() logs the warning above and
returns. The pending reset is not cancelled. Nothing restores config
space when it lands, so the endpoint goes back to power-on defaults by
itself: BARs cleared, Memory Space Enable cleared, MSI-X disabled.

If the driver was bound again in the meantime, for example on a module
reload, wouldn't the late reset also wipe the ATR windows, the
force-active hold and the IMASK settings that the new probe just
programmed? Below a non-hotplug port, nothing recovers the device until
the driver is bound again.

> +
> +	/* The reset returned the endpoint to its power-on defaults: put back
> +	 * the saved config space for the next driver that binds.
> +	 */
> +	pci_restore_state(pdev);
> +}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-t9xx_driver_v1-v15-0-14d1ca382e75%40compal.com

