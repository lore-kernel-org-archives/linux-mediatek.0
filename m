Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552BD606A689
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 20:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1KDQVlcA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaemTqlB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BgkGGKFZNQBi6+bkxcjuiZrjFoTz8ubjISLXMfku6Vo=; b=1KDQVlcAeliAwZDZLSGzNMly62
	EKA+XRM2NWfeRMofgB1yGB6wwKQD1jkA8uYMEp0fx6mCHGYmqwnitSoHGg/+HR3CMffgjEkMQXZtp
	ZO1S2+vZle2j9SM7RRTM/jFeDwTR+FHEcpu4pqtKmsSy1r/68m06LeSdab4qYlLdUoXZde505uoaK
	Hj/0qM7uxRlw4yp7HrCZDIjQI4J1Q1k9MLUS2ACFcMSPUMMqa+eqTG1rWESZE4SEMrJBFQ+yVv4d7
	zaF0bRLtF6ysYymW8oPHKi0NjbEtA3ivJs3R+Zh49pm0n6Fi9DeasgWdCbPJwJfwqiZCZU0s3cA7i
	h+BywZ1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdw1S-0000000F8z1-0Hgv;
	Wed, 16 Dec 2026 20:54:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdw1Q-0000000F8yh-10kk;
	Wed, 16 Dec 2026 20:54:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6B04A60098;
	Wed, 16 Dec 2026 20:54:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FAF1F01568;
	Wed, 16 Dec 2026 20:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454487;
	bh=BgkGGKFZNQBi6+bkxcjuiZrjFoTz8ubjISLXMfku6Vo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LaemTqlBF7T8ZXrIO1gCVkvJd2Ceelp1Pc1C4PH3mx4Qe95JYIiTg3NmdxSZhkZEC
	 j4sZrlA1tUA34stjV6PPgHF4FheYho1zxG2bzsMpK4gv4/PMJQIYj6g0/TEVrxCR/A
	 F/jrUOyL7ny24HO/0O9oiscOA+5QuUCGdcLrofsAK1lKG6FeEbDnn5Xtyjn58t4sEg
	 6B4PfnAu3FtOo4mhqCtGmlxGTj2b+6IAY7jT3RMvPWSS+JWkX84TX4qBJow0MrH7Ap
	 oniPdaQaER4R4j5ruLNbftDlp8y0Z0GXKR62KswXHNyN0JpUkp20p0aGL051qiT2z9
	 VZlWzNuCNtKzQ==
Date: Wed, 16 Dec 2026 14:54:44 -0600
From: Rob Herring <robh@kernel.org>
To: Alexander Letuchiy <asalde.le1@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-clk@vger.kernel.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 04/19] dt-bindings: clock: mediatek: Describe MT6895
 clock controllers
Message-ID: <20261216205444.GA363147-robh@kernel.org>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-4-50b3bea13c96@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-clk-mt6895-v1-4-50b3bea13c96@gmail.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 07:55:52PM +0300, Alexander Letuchiy wrote:
> Add bindings for the MT6895 apmixedsys, topckgen, vlpckgen, infracfg_ao,
> pericfg_ao, imp_iic_wrap, GPU PLL, UFS and multimedia (mminfra_config,
> mdpsys, imgsys, camsys, ccusys, vdecsys, vencsys) clock controllers, and
> the clock IDs.
> 
> Four of the PLLs and nine of the topckgen mux gates are shared with
> other processors in the SoC and are enabled through the hardware voter
> (HWV). As discussed for MT8196 [1][2], the HWV is not a separate clock
> controller but another register interface to part of the same one: the
> PLL rates, the mux parents and the actual state of the voted clocks are
> still in the apmixedsys and topckgen registers, and the other clocks of
> these controllers are not voted at all. Use the same
> mediatek,hardware-voter phandle as MT8196 for it, require it on
> apmixedsys and topckgen, which need it, and disallow it on the others.
> 
> The two GPU PLLs are in small controllers of their own, mfgpll and
> mfgscpll. As on MT8196, describe them with the system clock
> controllers.
> 
> The gate registers of the multimedia blocks and of ufscfg_pdn can only
> be accessed while their power domain is on, so require power-domains
> on the controllers of dip, wpe, ipe, venc and ufscfg_pdn. Disallow it
> on those whose gates SCPSYS needs as subsys clocks to switch the
> domains (mminfra_config, mdpsys, imgsys_main, camsys, ccusys, vdecsys):
> a power domain that needs a clock from a controller in that same
> domain could not be switched. imp_iic_wrap and ufscfg_ao are not in a
> power domain, so disallow it there too.
> 
> The display gates of mmsys0 and mmsys1 only get clock IDs: these blocks
> also hold the display routing, so their nodes belong to
> mediatek,mmsys.yaml and the mmsys driver registers their clocks, as on
> MT8196.
> 
> The infracfg_ao holds the reset lines of the thermal controller, and
> the UFS clock controllers those of the UFS host controller, so add
> the reset IDs and allow #reset-cells on these controllers.
> 
> [1] https://lore.kernel.org/all/20250701151149.136365-3-angelogioacchino.delregno@collabora.com/
> [2] https://lore.kernel.org/all/20250730105653.64910-10-laura.nao@collabora.com/
> 
> Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
> ---
>  .../bindings/clock/mediatek,mt6895-clock.yaml      | 151 +++++
>  .../bindings/clock/mediatek,mt6895-sys-clock.yaml  | 119 ++++
>  include/dt-bindings/clock/mediatek,mt6895-clock.h  | 627 +++++++++++++++++++++
>  include/dt-bindings/reset/mediatek,mt6895-resets.h |  20 +
>  4 files changed, 917 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/clock/mediatek,mt6895-clock.yaml b/Documentation/devicetree/bindings/clock/mediatek,mt6895-clock.yaml
> new file mode 100644
> index 000000000000..291389fbdcbd
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/mediatek,mt6895-clock.yaml
> @@ -0,0 +1,151 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/mediatek,mt6895-clock.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: MediaTek Functional Clock Controller for MT6895
> +
> +maintainers:
> +  - Alexander Letuchiy <asalde.le1@gmail.com>
> +
> +description: |
> +  The clock architecture in MediaTek SoCs is structured like below:
> +  PLLs -->
> +          dividers -->
> +                      muxes
> +                           -->
> +                              clock gate
> +
> +  The device nodes provide clock gate control in different IP blocks.
> +  The ufscfg_ao and ufscfg_pdn also provide reset lines of the UFS host
> +  controller.
> +
> +  The display clock gates of mmsys0 and mmsys1 are not described here:
> +  those blocks also route the display paths and are described by
> +  mediatek,mmsys.yaml.
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - mediatek,mt6895-camsys-main
> +          - mediatek,mt6895-camsys-mraw
> +          - mediatek,mt6895-camsys-rawa
> +          - mediatek,mt6895-camsys-rawb
> +          - mediatek,mt6895-camsys-rawc
> +          - mediatek,mt6895-camsys-yuva
> +          - mediatek,mt6895-camsys-yuvb
> +          - mediatek,mt6895-camsys-yuvc
> +          - mediatek,mt6895-ccusys
> +          - mediatek,mt6895-dip-nr-dip1
> +          - mediatek,mt6895-dip-top-dip1
> +          - mediatek,mt6895-imgsys-main
> +          - mediatek,mt6895-imp-iic-wrap-c
> +          - mediatek,mt6895-imp-iic-wrap-s
> +          - mediatek,mt6895-imp-iic-wrap-w
> +          - mediatek,mt6895-ipesys
> +          - mediatek,mt6895-mdpsys0
> +          - mediatek,mt6895-mdpsys1
> +          - mediatek,mt6895-mminfra-config
> +          - mediatek,mt6895-ufscfg-ao
> +          - mediatek,mt6895-ufscfg-pdn
> +          - mediatek,mt6895-vdecsys
> +          - mediatek,mt6895-vdecsys-soc
> +          - mediatek,mt6895-vencsys
> +          - mediatek,mt6895-vencsys-c1
> +          - mediatek,mt6895-wpe1-dip1
> +          - mediatek,mt6895-wpe2-dip1
> +          - mediatek,mt6895-wpe3-dip1
> +      - const: syscon
> +
> +  reg:
> +    maxItems: 1
> +
> +  '#clock-cells':
> +    const: 1
> +
> +  '#reset-cells':
> +    const: 1
> +
> +  power-domains:
> +    description:
> +      The power domain of the block, required on blocks whose gate
> +      registers can only be accessed while it is on. Not allowed on
> +      always-on blocks, nor on blocks whose gates SCPSYS needs as subsys
> +      clocks to switch power domains.
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - '#clock-cells'
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - mediatek,mt6895-camsys-main
> +              - mediatek,mt6895-camsys-mraw
> +              - mediatek,mt6895-camsys-rawa
> +              - mediatek,mt6895-camsys-rawb
> +              - mediatek,mt6895-camsys-rawc
> +              - mediatek,mt6895-camsys-yuva
> +              - mediatek,mt6895-camsys-yuvb
> +              - mediatek,mt6895-camsys-yuvc
> +              - mediatek,mt6895-ccusys
> +              - mediatek,mt6895-imgsys-main
> +              - mediatek,mt6895-imp-iic-wrap-c
> +              - mediatek,mt6895-imp-iic-wrap-s
> +              - mediatek,mt6895-imp-iic-wrap-w
> +              - mediatek,mt6895-mdpsys0
> +              - mediatek,mt6895-mdpsys1
> +              - mediatek,mt6895-mminfra-config
> +              - mediatek,mt6895-ufscfg-ao
> +              - mediatek,mt6895-vdecsys
> +              - mediatek,mt6895-vdecsys-soc
> +    then:
> +      properties:
> +        power-domains: false
> +    else:
> +      required:
> +        - power-domains
> +
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              enum:
> +                - mediatek,mt6895-ufscfg-ao
> +                - mediatek,mt6895-ufscfg-pdn

Shouldn't #reset-cells be required for these 2? Either the block has 
reset controls or it doesn't. Same comment on sys-clock.

> +    then:
> +      properties:
> +        '#reset-cells': false
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    clock-controller@11282000 {
> +        compatible = "mediatek,mt6895-imp-iic-wrap-c", "syscon";
> +        reg = <0x11282000 0x1000>;
> +        #clock-cells = <1>;
> +    };
> +  - |
> +    clock-controller@17000000 {
> +        compatible = "mediatek,mt6895-vencsys", "syscon";
> +        reg = <0x17000000 0x1000>;
> +        power-domains = <&scpsys 23>;
> +        #clock-cells = <1>;
> +    };
> +  - |
> +    clock-controller@112bc000 {
> +        compatible = "mediatek,mt6895-ufscfg-pdn", "syscon";
> +        reg = <0x112bc000 0x1000>;
> +        power-domains = <&scpsys 2>;
> +        #clock-cells = <1>;
> +        #reset-cells = <1>;
> +    };

