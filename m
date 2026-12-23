Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E02D606A333
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 09:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S/HZpFCs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTtxbFkO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vq8DH7W6/hgMu0Yjj2CPI2sHlorOAl/PT8euSKHBIGo=; b=S/HZpFCsJj5KhadhjYTWYqomiQ
	1k00F3/bNkZrcNr9xHKgjtF7p8RozNBNyQZi/9rwaaF7I4ovmdshjK5Nx/hUfzzRRSaoKGUfu4NHS
	SaDe432IhRVYesCh1aAqFywYCIuogXxYXtO/mnu91HrH4WclnZKg/EjlXemU8yeSosNwXtF5c7UWO
	7RRwlB9UY6YEGIbQdRQEKLDYHaMPkgcbLZG5DIqCH+UFgoVwyXVbqfrxNEc/F7WGNV/7DyZC3Kwcv
	3FQDthg+4y0g6ntJSPlUMwjteQF2dCa1YIbbbwyCksnXvfFFH/eZPvT3k+zuy0C/E7rcwI7MnLPeL
	+JfwrMcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIDY-0000000CrcM-2Odp;
	Wed, 23 Dec 2026 09:01:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIDW-0000000Crc3-0GxI;
	Wed, 23 Dec 2026 09:01:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1444B60D25;
	Wed, 23 Dec 2026 09:01:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EFC51F000D9;
	Wed, 23 Dec 2026 09:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016460;
	bh=Vq8DH7W6/hgMu0Yjj2CPI2sHlorOAl/PT8euSKHBIGo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XTtxbFkOP2Dp7QrlABjREv0vE5xGgYhOJXoEOKdXHWOS/M2VGWFC40MJJIz9hjAQi
	 sb732XFKFCaFawPJVi4qj7fgUvC2WPTZr6ikxrJVx+xNHaacmQlDGmVR7b0YTGFFRG
	 Qr+AM1/5gYwnoaFknPA5TYZQSTolKPla0/cxRyc0/L7siuO+YsiK1iXG7v00XC2PL2
	 8y4vcnBj5vGtcVzroPW/z1PdSbCwbEgtF59UZznH/bi9R/PUZyB83yq2cV7xrBQGPD
	 VU2TArRFtFOGiJfLJKZ9w7v5WmZQQejovJlueHVfZhXAbnUPuaiTAmDPoBj6m05bFn
	 nGz8udNBUGSeg==
Date: Wed, 23 Dec 2026 10:00:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: airoha: npu: add clock
 and OPP property
Message-ID: <20261223-remarkable-quail-of-opposition-ab5b30@quoll>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
 <20261222153711.369425-2-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222153711.369425-2-ansuelsmth@gmail.com>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 04:37:08PM +0100, Christian Marangi wrote:
> Permit to attach the NPU clock and OPP table to the NPU node to permit
> scaling it with the 3 state of idle, nominal and turbo mode.
> 
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  .../bindings/net/airoha,en7581-npu.yaml       | 30 +++++++++++++++++++
>  1 file changed, 30 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> index aefa19c5b424..105ef76efacd 100644
> --- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> +++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> @@ -23,6 +23,9 @@ properties:
>    reg:
>      maxItems: 1
>  
> +  clocks:
> +    maxItems: 1
> +
>    interrupts:
>      items:
>        - description: mbox host irq line
> @@ -64,18 +67,43 @@ properties:
>        - description: Firmware name of RiscV core
>        - description: Firmware name of Data section
>  
> +  operating-points-v2:
> +    maxItems: 1
> +

Missing opp-table

>  required:
>    - compatible
>    - reg
>    - interrupts
>    - memory-region
>  
> +dependentRequired:
> +  clocks: [operating-points-v2]
> +  operating-points-v2: [clocks]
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

Opp table outside of device node is also outside of scope, so drop.

Best regards,
Krzysztof


