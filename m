Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE23606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 18:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ChFe8RO8;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=cjkF/65T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mhKmGJyIUrckzrwf0Y59Zg1auXOTJRUBBvmv9I5Y3w4=; b=ChFe8RO8aH/pM2
	0NGGn9ciCFG/T4qauPZmcGlx6Ch26BXxznll6QgVtqCerLeYIXRTfXVCBxqkF2sc2PtZ1tWFuXasa
	gl5nWD3eXI5e3wTkVoihie2PeHRNPhF/gxm7YY441gv0g6kHyOZJLRBUfCExiUAYu1cEkgIpaxvfP
	ysMk+uRSaQmqFn1EbK4mJsfKJ9klkTwVH895o7tRCMEcxSQyQO05YqB4bf4MKzXT8YPTJS9XM71c5
	7NWUbHvj9Pz0T9HD5roPiKFMGnfoLEZH+OaikDWdv/7r1St0YK2dOolSaobcoLjBFvuA2mprt4Kr2
	gG9e/CKSXoqXTYREwsJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjL6Y-00000000Pzx-42h7;
	Thu, 31 Dec 2026 18:42:26 +0000
Received: from mx3.wp.pl ([212.77.101.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjL6V-00000000Pz7-36n0
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 18:42:25 +0000
Received: (wp-smtpd smtp.wp.pl 46394 invoked from network); 31 Dec 2026 19:42:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1798742541; bh=mhKmGJyIUrckzrwf0Y59Zg1auXOTJRUBBvmv9I5Y3w4=;
          h=Subject:To:Cc:From;
          b=cjkF/65TAzFRzM7C+Vuuj3SzYk21xeCNp6N7rYkmRFnejUWVJ5/g/3b73XKzzBbOR
           NV/6ls8AuVEcYsFWu4OidYXp//w+QbBaya9XcPkqoossm2oV6LAzRLqyN/MDFxSzq2
           JAOh+CRVHvl/AQE9Unl+SYegpyElo6/RMAbatklRsUcJEFT2T3ObqnPdJ13JKGGD7H
           +1aCYwArPo6jHcIqKQ7XRgcM9+n6NwWKLt9MDQCnD5qXoBdCzmpKlqFQpLJoQ6W0ZB
           z0VUnsIMO+vhG6gi2zSIUWbusbQuHPAx4jgKxnWdGAKZshRxdi27gbunZdaoolf8c9
           e7XKtabU3NpgA==
Received: from [192.168.3.224] (83.5.234.122.ipv4.supernova.orange.pl [83.5.234.122])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP; 31 Dec 2026 19:42:21 +0100
Message-ID: <7f29441d-8aa5-46a1-b18a-3d1e1ed9621f@wp.pl>
Date: Thu, 31 Dec 2026 19:42:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] Revert "net: phy: mediatek: enable interrupts on
 AN7581"
To: Xiaozhong Zhou <oss@qwerdf.com>, Daniel Golle <daniel@makrotopia.org>,
 Qingfang Deng <dqfext@gmail.com>, SkyLake Huang
 <SkyLake.Huang@mediatek.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Simon Horman <horms@kernel.org>,
 Benjamin Larsson <benjamin.larsson@genexis.eu>,
 "Chester A . Unal" <chester.a.unal@arinc9.com>,
 Christian Marangi <ansuelsmth@gmail.com>,
 Lorenzo Bianconi <lorenzo@kernel.org>
References: <20261229071713.226007-1-oss@qwerdf.com>
Content-Language: en-US
From: Aleksander Jan Bajkowski <olek2@wp.pl>
In-Reply-To: <20261229071713.226007-1-oss@qwerdf.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-WP-MailID: a074e374ccf4d887c0b4f4081b2894cf
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [YYMk]                               
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_104223_942894_35F61839 
X-CRM114-Status: GOOD (  22.95  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xiaozhong,

Internal PHY interrupts definitely work on the Gemtek W1700k
(Airoha AN7581). Maybe there's something wrong with your setup?

On 12/29/26 08:17, Xiaozhong Zhou wrote:
> This reverts commit 2e229771543b2b20e1fe29da00df80c917469449.
>
> That commit enabled interrupt handling on MTK_GPHY_ID_AN7581 assuming
> internal switch PHY interrupts behave like MT7988. Unlike AN7581,
> sibling PHYs EN7528 and AN7583 in mtk-ge-soc.c remain on polling.
>
> Discovered in real use on a Nokia XG-040G-MD (Airoha AN7581) running
> an OpenWrt-based Linux 7.4 kernel (with unmodified mtk-ge-soc.c and
> unmodified mt7530 IRQ handling) and an out-of-tree OpenWrt device tree
> declaring "airoha,en7581-switch" with interrupt-controller per
> Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
> (mt7530-mmio with REGMAP_IRQ, GIC_SPI 31 / GICv3 INTID 63,
> IRQ_TYPE_LEVEL_HIGH). Observed with the external lan1 PHY admin-down,
> link-change interrupts on the internal gigabit ports (lan2-lan4) stall:
> after link-down the interface retains carrier=1, and after link-up
> (with the link partner at 1000Mb/s Full) the port stays stuck in
> NO-CARRIER with 100% packet loss.
>
> Reproducer and register observations on lan3 (gsw_phy3, interrupts =
> <3>) with lan1 admin-down:
> - Bring lan3 link down or up while monitoring /proc/interrupts and
>    /sys/class/net/lan3/carrier: GICv3 INTID 63 does not increment and
>    carrier does not update.
> - MT7530_SYS_INT_EN (0x7008) reads 0x0000001c. MT7530_SYS_INT_STS
>    (0x700c) persistently reads 0x00080000 at idle (bit 19, masked in
>    0x7008 and unmapped in mt7530_irqs[]) and becomes 0x00080008 when
>    port bit 3 latches during a lan3 link change.
> - An explicit W1C write of 0x00080000 to 0x700c leaves bit 19 stuck at
>    0x00080000 and does not prevent subsequent link-flap stalls.
> - Reading port registers outside the 0x7000 system-control block
>    (MT7530_PMSR_P(), MT753X_PMCR_P(), MT7530_PCR_P()) does not wake
>    GICv3 INTID 63, whereas a single 32-bit CPU read of MT7530_SYS_CTRL
>    (0x7000), MT7530_SYS_INT_EN (0x7008), or MT7530_SYS_INT_STS (0x700c)
>    immediately delivers GICv3 INTID 63 and updates carrier (on 0x700c
>    the read returns 0x00080008 before regmap_irq_thread() clears bit 3
>    back to 0x00080000). That immediate delivery also rules out misrouted
>    GIC_SPI 31 wiring or inverted IRQ polarity in DT.
>
> Because MT7531_PHY_IAC (0x701c) sits in the same 0x7000 system-control
> register block, periodic MDIO polling of another active external PHY on
> the switch MDIO bus may mask this stall during casual testing, though
> that interaction was not directly A/B tested.
>
> Reverting in mtk-ge-soc.c is preferred over skipping mt7530_setup_irq()
> for ID_EN7581 because existing device trees declare interrupt-controller
> on the switch and per-PHY interrupts,

That’s not true. OpenWRT doesn’t have any PHY interrupts defined in
an7581.dtsi.
>   which would cause
> fwnode_mdiobus_phy_device_register() to hit -EPROBE_DEFER without an
> irq_domain; mt7530.c also cannot suppress it via bus->irq[] because
> fwnode_mdiobus_phy_device_register() overwrites phy->irq from the
> per-PHY DT interrupts property. Since MTK_GPHY_ID_AN7581 is an
> AN7581-internal PHY whose removed callbacks only defer IRQ management
> to the parent switch IRQ controller, cleanly reverting it avoids adding
> a new mt7530 quirk for a regression fix and lets phylib fall back to
> PHY_POLL in phy_probe() (matching EN7528 and AN7583) while keeping
> device trees intact until the switch IRQ delivery issue is understood.
>
> Hardware validation on Nokia XG-040G-MD (same Linux 7.4 kernel) verified
> PHY_POLL operation by removing the gsw_phy2-4 interrupts properties in
> DT: lan2-lan4 attach with irq=POLL, GICv3 INTID 63 stays at 0, and lan3
> recovers automatically across 3/3 consecutive link-down/link-up cycles
> with 0% packet loss and unchanged load average (0.00). Dropping
> .config_intr and .handle_interrupt produces the same runtime PHY_POLL
> state: fwnode_irq_get() maps the virq, then
> phy_probe()/phy_attach_direct() overrides phydev->irq to PHY_POLL
> without calling phy_request_interrupt() or unmasking MT7530_SYS_INT_EN.
> This driver-level revert itself has not been separately boot-tested on
> the device.
>
> Fixes: 2e229771543b ("net: phy: mediatek: enable interrupts on AN7581")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaozhong Zhou <oss@qwerdf.com>
> ---
> Notes:
> - Coordination with net-next: Christian Marangi's pending v8 series
>    splitting Airoha PHYs into drivers/net/phy/mediatek/airoha-ge-soc.c
>    currently copies .config_intr and .handle_interrupt onto
>    AIROHA_GPHY_ID_AN7581; Cc'ing Christian so v9 does not re-introduce
>    them.
>
>   drivers/net/phy/mediatek/mtk-ge-soc.c | 2 --
>   1 file changed, 2 deletions(-)
>
> diff --git a/drivers/net/phy/mediatek/mtk-ge-soc.c b/drivers/net/phy/mediatek/mtk-ge-soc.c
> index 026ac20d..35d5a495 100644
> --- a/drivers/net/phy/mediatek/mtk-ge-soc.c
> +++ b/drivers/net/phy/mediatek/mtk-ge-soc.c
> @@ -1572,8 +1572,6 @@ static struct phy_driver mtk_socphy_driver[] = {
>   	{
>   		PHY_ID_MATCH_EXACT(MTK_GPHY_ID_AN7581),
>   		.name		= "Airoha AN7581 PHY",
> -		.config_intr	= genphy_no_config_intr,
> -		.handle_interrupt = genphy_handle_interrupt_no_ack,
>   		.probe		= an7581_phy_probe,
>   		.led_blink_set	= mt798x_phy_led_blink_set,
>   		.led_brightness_set = mt798x_phy_led_brightness_set,


Best regards,
Aleksander


