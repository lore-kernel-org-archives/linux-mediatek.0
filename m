Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF971606A6A2
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 18:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bJC9N/Lt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ueyx4dtR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KqMxj6lxpKfIGtg0E4UFOFrp6oy0nM//m3Eo8fjxqpA=; b=bJC9N/Lt0ZpwdtI2iIDdfqGFNZ
	5UYG6edF0+LFmZaUBbHyhocCsk3mF7bp071Cz2EImMA4zNs0RIINTp9lGx7I22xZyvUM24sFPhUS7
	4xY5xRyT0ph+ZwLxMQT0ms5u6t3LFeYO7EnmCcYuM5jW+pOuca51M5N/qo5Gqpgsrg8Tsmw1TrMJl
	NjIF7aIEDkB5397udYozG2WpokhhT3SUPplUmPftClxx46LMY1lVThpl5jXchcWJlBUUO2WYwhE2S
	02MX83R0CIBGJGiRaelzF20TVrZbxxERnvb8kOmT05+5Q74HTL7CLMNOS0LzCQDrX2UCwvlCvP7dE
	owYGgPnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMeQ-0000000Cztz-2aTe;
	Wed, 09 Dec 2026 18:44:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMeJ-0000000Czpd-28pv;
	Wed, 09 Dec 2026 18:44:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9A53760E28;
	Wed,  9 Dec 2026 18:44:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A7D31F00A18;
	Wed,  9 Dec 2026 18:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841858;
	bh=KqMxj6lxpKfIGtg0E4UFOFrp6oy0nM//m3Eo8fjxqpA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ueyx4dtRJLgrM2oJQE3wJH9sGiUpe9IoapR/2joLom9uVZkRir0jFTM5MgwM2f4fw
	 GF43DUEMtFt8hEMHwbEUHJj4LUHNRgy3bRAaRdDYTwBmC0EUg72J5RQ7BAvPOvkwH5
	 7MZUckn0CYGbgd5giS7FeeWxpCh45ix+ComTCxLukSXYF1ynyadQWj7BsW/O9QZurz
	 41QHwiZTjK0Gp7FtvJqLktH55Y4gHybWjXuNW7LHRDgrK3OxTm6DM378n3B8thNxvt
	 NFf3w6DH3SL/ltiQnNB8eAr5T3lMj1RjaG6i/jIc5yWIYTRUYCW4sPQPdKNWTQNmvw
	 5E3IyTCEhUyDw==
Subject: Re: [PATCH net-next 05/13] dt-bindings: net: mediatek,net: fix the
 ralink,rt5350-eth constraints
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:16 +0000
Message-ID: <179684185677.3148.688627843199496796@kernel.org>
In-Reply-To: <20261205172152.3142989-6-hjf3108@gmail.com>
References: <20261205172152.3142989-6-hjf3108@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The rewritten ralink,rt5350-eth branch in
  Documentation/devicetree/bindings/net/mediatek,net.yaml does not…
- [Low] The patch is a schema fix ('fix the ralink,rt5350-eth
  constraints') but has no Fixes: tag.
- [Low] For ralink,rt5350-eth the patch lowers `clocks`/`clock-names`
  minItems to 1, but defines no rt5350-specific clock count or name.

--

dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints

This patch lowers the top-level clocks/clock-names and resets/reset-names
minimums in mediatek,net.yaml. It moves the mediatek,ethsys requirement and
the stricter clock/reset counts into an else: branch that applies to the
non-rt5350 compatibles. For ralink,rt5350-eth it now forbids
mediatek,ethsys and mediatek,wed.

> RT5350/MT7628, under ralink,rt5350-eth, have no ethsys syscon and no
> WED, and fewer clocks and resets. The binding still requires
> mediatek,ethsys and at least two clocks and three resets, and allows
> mediatek,wed.
>
> Only require these for the MediaTek SoCs, and disallow mediatek,ethsys
> and mediatek,wed for ralink,rt5350-eth.
>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

[Severity: Low]
The subject calls this a fix, but there is no Fixes: tag. Should one be
added?

The rt5350 if/then block with mediatek,wed: minItems: 2 came from:

  bc41fbbf6faa ("dt-bindings: net: mediatek,net: Correct bindings for MT7981")

The unconditional mediatek,ethsys requirement for ralink,rt5350-eth goes
back to:

  c78c5a660439 ("dt-bindings: net: mediatek,net: convert to the json-schema")

The global clocks/clock-names minItems: 2 came from:

  06ab21c3cb6e ("dt-bindings: net: mediatek,net: add top-level constraints")

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> index 6bbd83c6aaf74..a7291852bf65b 100644
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> @@ -31,11 +31,11 @@ properties:
>      maxItems: 1
>  
>    clocks:
> -    minItems: 2
> +    minItems: 1
>      maxItems: 24
>  
>    clock-names:
> -    minItems: 2
> +    minItems: 1
>      maxItems: 24

[Severity: Low]
The top-level minimum is now 1, and the rt5350 then: branch has no clocks
or clock-names constraint. Does that mean an rt5350 node validates with
anywhere from 1 to 24 clocks, under any names?

clocks and clock-names are still in the top-level required list, but no
clock name is defined for this compatible. mtk_probe() only looks up the
names in mtk_clks_source_name[], and rt5350_data.required_clks is
MT7628_CLKS_BITMAP (0). A misspelled or arbitrary clock name is therefore
ignored without any warning.

On RT5350 the ethernet clock is the critical "bus" peripheral clock from
clk-mtmips.c:

	{ CLK_PERIPH("10100000.ethernet", "bus") },

Later commits in this series limit rt2880/rt3050/rt3883 to clocks:
maxItems: 1 and clock-names: items: [const: fe]. Should ralink,rt5350-eth
get a matching clock constraint?

>  
>    interrupts:
> @@ -58,9 +58,11 @@ properties:
>      maxItems: 1
>  
>    resets:
> +    minItems: 1
>      maxItems: 3
>  
>    reset-names:
> +    minItems: 1
>      items:
>        - const: fe
>        - const: gmac
> @@ -442,12 +444,30 @@ allOf:
>        properties:
>          compatible:
>            contains:
> -            const: ralink,rt5350-eth
> +            enum:
> +              - ralink,rt5350-eth
>      then:
>        properties:
> -        mediatek,wed:
> +        mediatek,ethsys: false
> +
> +        mediatek,wed: false

[Severity: Medium]
This branch only forbids mediatek,ethsys and mediatek,wed. Should it also
require resets?

The top-level required list is compatible, reg, interrupts, clocks and
clock-names. An rt5350 node with no resets property therefore passes
dtbs_check.

The driver can't probe that node, though. For rt5350_data (MT7628_CAPS),
mtk_hw_init() does:

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_hw_init() {
    ...
	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628)) {
		ret = device_reset(eth->dev);
		if (ret) {
			dev_err(eth->dev, "MAC reset failed!\n");
			goto err_disable_pm;
    ...
}

device_reset() is __device_reset(dev, false). That calls:

	__reset_control_get(dev, NULL, 0, RESET_CONTROL_EXCLUSIVE)

which is not optional, so it returns an error when the node has no reset
at index 0.

This patch also forbids mediatek,ethsys here, which leaves the reset
controller as the only FE reset path for this compatible.

This branch also still allows up to three resets named fe/gmac/ppe, while
the driver only uses index 0. Would resets: maxItems: 1 and reset-names:
maxItems: 1, plus required: [resets], fit this branch better?

Later in the series, "dt-bindings: net: mediatek,net: add ralink,rt2880-eth"
and its sibling patches add a block for rt2880/rt3050/rt3883 with exactly
those constraints. ralink,rt5350-eth is not in that block, even though
mtk_is_ralink() covers MTK_SOC_MT7628 and it goes through the same
device_reset() path. Could rt5350 be added to that block, or could the
same constraints go here?

One small point about the commit message, which says:

  "The binding still requires mediatek,ethsys and at least two clocks
  and three resets"

resets was never in the required list. dtschema's minItems = maxItems
fixup only forced three entries when the property was present. Could this
sentence be reworded?

> +    else:
> +      properties:
> +        clocks:
>            minItems: 2

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com

