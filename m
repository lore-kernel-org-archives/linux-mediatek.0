Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C48F60A262B
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 18:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y0Ew3lMv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbxGYKTw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S7ogoaktPditnShY6f2s7BZWM3ibGnttrmSo0oQPmVA=; b=y0Ew3lMvfwvkcLUjs/gl0e+Hv5
	HmjBQFzOE4ABeQwyQdsWdPuDdjucVwWfxqwOXa/4xeHcsb2+i1trrbBn7B8yn+GhlmMhCJNGLQUDs
	J9V6xYPDi0LUVmdD82arBLd7lFELSMfkYVPS+ViYXpSPq2P5EAaCgq4llS3vWuUkpfNWcUbmkNpQ3
	1TFuzMBo/IhW0jqOBjBJQ+OD10Z1cSwhtttW9OuZfIH+UuDwTXvTN9WBDHfwWPefdpiLfKa+vpnUQ
	j0nekrPFlf+bIrAE5pjFfP62LJrF2aKo/RbiLovWF11FCsGKhZhzIdswJT6laMN9Wv1aHZiM3zruQ
	VpI+rJEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMeQ-0000000Czua-3Gwb;
	Wed, 09 Dec 2026 18:44:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMeK-0000000CzqU-3rMX;
	Wed, 09 Dec 2026 18:44:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5EC4A61808;
	Wed,  9 Dec 2026 18:44:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F075A1F00A14;
	Wed,  9 Dec 2026 18:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841860;
	bh=S7ogoaktPditnShY6f2s7BZWM3ibGnttrmSo0oQPmVA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LbxGYKTwJgBAN58bjFI8z2hu2v5LQf81ybJv0T1+HdZyRzayVIqBz8o/rn5QtgWeF
	 ACrJkRIy3YD+3LIk3tYQ5bMTiUEGtc7DOM/Qs1VgEp6zxIDXmqoQK1HyWPmBUqOnSk
	 4NiTGC0nHv3JnWLwQ0GVatm/hymVCODwUCUjhIwdqj7ysgS79IAlFjVSEnCpajZqiD
	 tXXIvy4tco3MuDLUKixfkX66nmmXy4fkVuUvSvwSbjpGpZRKp2C26COAMEnQ1q8HCY
	 Kojub4ZEfeCXPqJr/qLc4hHQBXoWQJ304RsEM6QELglvKKQyLFCRG+uQx8uyjhGe/7
	 hb/E0U/tW65wA==
Subject: Re: [PATCH net-next 06/13] dt-bindings: net: mediatek,net: add
 ralink,rt3883-eth
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:18 +0000
Message-ID: <179684185851.3148.5451884359914007059@kernel.org>
In-Reply-To: <20261205172152.3142989-7-hjf3108@gmail.com>
References: <20261205172152.3142989-7-hjf3108@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new `ralink,rt3883-eth` branch in
  Documentation/devicetree/bindings/net/mediatek,net.yaml only limits…
- [Low] The concern is that this patch documents `ralink,rt3883-eth` in
  the compatible enum of…

--

dt-bindings: net: mediatek,net: add ralink,rt3883-eth

This patch adds the ralink,rt3883-eth compatible to the mediatek,net
binding. It adds an rt3883-specific allOf branch that limits interrupts,
clocks and resets to one entry each. It also adds rt3883 to the shared
Ralink branch that forbids mediatek,ethsys and mediatek,wed.

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> index a7291852bf65b..5c3ec3b3a4833 100644
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> @@ -25,6 +25,7 @@ properties:
>        - mediatek,mt7981-eth
>        - mediatek,mt7986-eth
>        - mediatek,mt7988-eth
> +      - ralink,rt3883-eth
>        - ralink,rt5350-eth

[Severity: Low]
At this commit, of_mtk_match[] in drivers/net/ethernet/mediatek/mtk_eth_soc.c
has no entry for ralink,rt3883-eth. The enum also takes only one string, so
ralink,rt5350-eth can't be used as a fallback. Is that intended?

A later patch in the series, "net: ethernet: mtk_eth_soc: add RT3883
support", seems to resolve this by adding:

	{ .compatible = "ralink,rt3883-eth", .data = &rt3883_data },

That entry has its own RT2880-family register map and caps, so no fallback
compatible is needed. No in-tree DTS uses the string before the driver
entry is added, and adding the binding first is the usual order, so this is
probably fine as is.

[ ... ]

> @@ -440,11 +441,41 @@ allOf:
>          mediatek,wed:
>            minItems: 2
>  
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: ralink,rt3883-eth
> +    then:
> +      properties:
> +        interrupts:
> +          maxItems: 1
> +
> +        interrupt-names:
> +          maxItems: 1
> +
> +        clocks:
> +          maxItems: 1
> +
> +        clock-names:
> +          items:
> +            - const: fe
> +
> +        resets:
> +          maxItems: 1
> +
> +        reset-names:
> +          maxItems: 1
> +
> +      required:
> +        - resets

[Severity: Low]
Should this branch also forbid the properties that only the newer MediaTek
SoCs have?

For rt3883, neither this branch nor the shared Ralink branch below rules
out sram, mediatek,infracfg, mediatek,sgmiisys, mediatek,wed-pcie,
mediatek,hifsys or power-domains. The shared branch only has:

    then:
      properties:
        mediatek,ethsys: false

        mediatek,wed: false

(The else branches of the mt2701/mt7623 and mt7622 blocks already rule out
mediatek,pctl and mediatek,pcie-mirror.)

The mediatek,mt7621-eth branch is the closest single-interrupt variant, and
it does forbid them:

        sram: false

        mediatek,infracfg: false

        mediatek,wed: false

        mediatek,wed-pcie: false

As written, an rt3883 node containing something like
mediatek,sgmiisys = <&x>; or sram = <&y>; would pass dt_binding_check. The
driver would ignore it, because RT3883_CAPS is (MTK_RGMII | MTK_SHARED_INT |
MTK_SOC_RT2880) and has no MTK_SGMII, MTK_INFRA or MTK_SRAM.

The gap is still there at the end of the series. It also affects
ralink,rt2880-eth and ralink,rt3050-eth, which "dt-bindings: net:
mediatek,net: add ralink,rt2880-eth" and "dt-bindings: net: mediatek,net:
add ralink,rt3050-eth" add to the same two branches. ralink,rt5350-eth
already had the same gap before this patch.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com

