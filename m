Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D792B606A338
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 21:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OtU2ismm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNsU8INY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=03JUoytEd4ZWp/+i3MlTeeDtxSWRvNmQIylH6QA1+A8=; b=OtU2ismmy/UQ6+jM6jaTLVcUcG
	YNguu8Xy6JeGsfVEuyRwPnxL+I8dGt1GokO2hHOHEsMRjsLoTOA9i2OuuXv4HMfzIwFOZ6FJDFjRb
	8/q0735MJSACFp4gu1DebaZyeaUgQdAqvz7wYkc/JEZuRrx+XGKVIlFhcH47srTzsLciBgnvk2Yq2
	L6MdSMmnM7Z/v9dj0Mu5tF2OLg0koDhQrh1OsDfU081Lb0ROQBt65/HTZHKlkMxmKObo6bawqlk28
	VsyoQ91wmiXLMgcQZfc3H02LVDuRQqyM0QrDcnDySkBKjVuHdH0LnJqyFMETQBNTVmFbwota7UcD2
	2ir7PP+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgqUz-0000000Fj5k-1nCr;
	Thu, 24 Dec 2026 21:37:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgqUx-0000000Fj5M-2OXH;
	Thu, 24 Dec 2026 21:37:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8C6AD60D76;
	Thu, 24 Dec 2026 21:37:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802781F000DD;
	Thu, 24 Dec 2026 21:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798148238;
	bh=03JUoytEd4ZWp/+i3MlTeeDtxSWRvNmQIylH6QA1+A8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WNsU8INY0r9QOG21e2lJZdXJAulPNnyAy6Dj3gR5Jrd4AGDkcfx2ZuepdSqfrPOkQ
	 srQMUjyP9eowyqzAsFqhM0F8hTckNRg8N6IC7CSEH8xoMpt95EPZuw9nmdVU9z4zC6
	 hijbmYHhgnTP1mOuYrHpzS0qldMSANf6luMMLVW3sG/M1xwPIJzRSkP1HkJtRTOfGf
	 Xz1bSAMHeHwQ45QrtCoXFmxBYflX21a7c2hJ5YjVg0t379QEt6145E3U7Ek0q1k5Y2
	 76AoZAQwpyWctnQ2pel5cr4xt80js4gBEv/6a73996VGlERelkLtB2+ALEiG9xScdb
	 07jqJwhmGtRBw==
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: airoha: npu: add clock
 and OPP property
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, lorenzo@kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Thu, 24 Dec 2026 21:37:17 +0000
Message-ID: <179814823706.179043.5059959421086090985@kernel.org>
In-Reply-To: <20261222153711.369425-2-ansuelsmth@gmail.com>
References: <20261222153711.369425-2-ansuelsmth@gmail.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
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

- [Medium] The binding (and the series) promise NPU frequency scaling
  between idle/nominal/turbo through `clocks = <&scuclk EN7523_CLK_NPU>`…
- [Low] In Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml,
  `dependentRequired: clocks: [operating-points-v2]` (line 80) makes it…
- [Low] Concern: the binding documents `clocks` and `operating-points-v2`
  for airoha,en7581-npu, but drivers/net/ethernet/airoha/airoha_npu.c…

--

dt-bindings: net: airoha: npu: add clock and OPP property

This commit adds optional clocks and operating-points-v2 properties to the
Airoha EN7581 NPU binding. It makes the two properties depend on each other
through dependentRequired. It also extends the example with a three-entry
OPP table (400/600/720 MHz) and the EN7523_CLK_NPU clock.

> diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> index aefa19c5b4246..105ef76efacd3 100644
> --- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> +++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml

[ ... ]

> @@ -64,18 +67,43 @@ properties:
>        - description: Firmware name of RiscV core
>        - description: Firmware name of Data section
>  
> +  operating-points-v2:
> +    maxItems: 1
> +
>  required:
>    - compatible
>    - reg
>    - interrupts
>    - memory-region
>  
> +dependentRequired:
> +  clocks: [operating-points-v2]
> +  operating-points-v2: [clocks]

[Severity: Low]
Is the forward direction of this dependency (clocks: [operating-points-v2])
needed?

The NPU clock is an input to the block whether or not the OS scales it.
With this rule, a node that describes only the clock, for enabling and
gating without DVFS, fails dt_binding_check. The same applies to
airoha,an7583-npu, which uses this schema.

Later in the series, "net: airoha: npu: attach passive devfreq scaling"
handles exactly that case.

airoha_npu_probe():
    clk = devm_clk_get_optional_enabled(dev, NULL);

airoha_npu_devfreq_probe():
    ret = dev_pm_opp_of_add_table(dev);
    if (ret) {
        devres_free(ctx);
        if (ret == -ENODEV)
            return 0;

So the driver accepts a clock with no OPP table, but the schema rejects it.

The reverse direction (operating-points-v2: [clocks]) makes sense, since a
clock-scaled OPP table needs the clock. Would keeping only that direction be
enough? The commit message also doesn't mention the two-way requirement.

> +
>  additionalProperties: false
>  
>  examples:
>    - |
> +    #include <dt-bindings/clock/en7523-clk.h>
>      #include <dt-bindings/interrupt-controller/arm-gic.h>
>      #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    npu_opp_table: opp-table-npu {
> +      compatible = "operating-points-v2";
> +
> +      opp-400000000 {
> +        opp-hz = /bits/ 64 <400000000>;
> +      };
> +
> +      opp-600000000 {
> +        opp-hz = /bits/ 64 <600000000>;
> +      };
> +
> +      opp-720000000 {
> +        opp-hz = /bits/ 64 <720000000>;
> +      };
> +    };
> +
>      soc {
>        #address-cells = <2>;
>        #size-cells = <2>;
> @@ -83,6 +111,7 @@ examples:
>        npu@1e900000 {
>          compatible = "airoha,en7581-npu";
>          reg = <0 0x1e900000 0 0x313000>;
> +        clocks = <&scuclk EN7523_CLK_NPU>;

[Severity: Medium]
Can this clock actually switch between the OPPs in the example table?

In drivers/clk/clk-en7523.c, en7581_register_clocks() reads
REG_NPU_CLK_DIV_SEL once at probe. It then registers EN7523_CLK_NPU as a
fixed-rate clock:

drivers/clk/clk-en7523.c:en7581_register_clocks() {
    ...
		rate /= en7523_get_div(desc, val);

		hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
    ...
}

The clock has no rate ops and no CLK_SET_RATE_PARENT, so clk_round_rate()
always returns the rate set at boot.

The later patch "net: airoha: npu: attach passive devfreq scaling" adds
this to airoha_npu_devfreq_target():

    rounded_rate = clk_round_rate(ctx->clk, rate);
    if (rounded_rate < 0)
        return rounded_rate;
    if (rounded_rate != rate)
        return -EINVAL;

So every OPP except the rate the bootloader programmed fails. The passive
governor sets an initial target when it starts. If that target is a
different OPP, governor start fails and so does probe:

airoha_npu_probe()
  airoha_npu_devfreq_probe()
    devm_devfreq_add_device()
      passive governor DEVFREQ_GOV_START
        devfreq_update_target()
          airoha_npu_devfreq_target()
            -> -EINVAL

When that happens, the NPU is not available. If the initial OPP does match
the boot rate, each later CPU frequency change that maps to another NPU OPP
logs "failed to update the frequency" and the NPU frequency stays the same.

The binding requires clocks and operating-points-v2 together. Does
clk-en7523 first need rate-setting support for the NPU mux/divider? The
commit message doesn't mention that dependency.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222153711.369425-1-ansuelsmth%40gmail.com

