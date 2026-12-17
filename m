Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0BA606A332
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 07:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wcEawac4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEbA3u7I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WlcAjZff0AtdBdudHOl/ROK7LUoDDVmQo45y1d1Ls38=; b=wcEawac4Jx6nTPgTEM7n0ODeFv
	HBiFnS5bzN1tgVtb9dAeV7wW7AIWlS0wlQMolp4lkt4YKKNL4adol5VFq4jSMQEMFN+Q/j5PvGnKp
	lZ5vir0q1yay/sJol1OGZ9qP5F3boEOoa8cS85R7UPiDIC1xP8r+nSG1Ar+CyqGOOtpcKgRp5t+er
	86ircDmfsaZf+A9hWdclbpMQtAqm7VeLpfZQk93pBowDIv7YWdE4+M0qXdMzQrfjZhm0axkUizpRS
	trFulU03hLizhDq2pb5Y8n2/Cbzthk37V0lNQpb1XGNk/TiG71d4Qb6/XHWIItIVWvd5mic60tR9K
	HGXCTxcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe65m-0000000Fz2p-2bZd;
	Thu, 17 Dec 2026 07:39:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe65k-0000000Fz2a-2TVF;
	Thu, 17 Dec 2026 07:39:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 53CCA43744;
	Thu, 17 Dec 2026 07:39:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D3C41F00936;
	Thu, 17 Dec 2026 07:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493196;
	bh=WlcAjZff0AtdBdudHOl/ROK7LUoDDVmQo45y1d1Ls38=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JEbA3u7I4Py6FpoCsNJ39SsgIMJrFc9SMbp99UHzJh8yAi7wEKdkkf6J9+wttGcb4
	 +dihvjWtDIHqICx5iNBgdCP3wlJood2hZwKS9vLDuFpfmlFZbg6TP3jlzIAaE15sa7
	 XHhQkurc+5ogG4fj3xmrJOdQtlpAf9Ztgu6cJJPQm+cN7Qhm32p/CPrx2JIhVO+Hqu
	 UXeyiLDncBoCKuwdfxqvg1OMzTqZ1gBvcKEgRdJjKpnekDeoVvaOKgB85k6YKKvSxC
	 hFjxL1EG44oSKiWCeGmZFVGIgYTvGX5ilxSWr2di+d7tlttB4nRZw2YB+uFQ+BK87Y
	 ngBg31jbRTiRw==
Date: Thu, 17 Dec 2026 08:39:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: airoha: npu: add clock
 and OPP property
Message-ID: <20261217-vociferous-hog-of-glory-20ab75@quoll>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
 <20261216063717.1771359-2-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216063717.1771359-2-ansuelsmth@gmail.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 07:37:11AM +0100, Christian Marangi wrote:
> Permit to attach the NPU clock and OPP table to the NPU node to permit
> scaling it with the 3 state of idle, nominal and turbo mode.
> 
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> index aefa19c5b424..da47bb58ecfa 100644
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
> @@ -64,6 +67,8 @@ properties:
>        - description: Firmware name of RiscV core
>        - description: Firmware name of Data section
>  
> +  operating-points-v2: true

So you also need opp-table, no? And power domains?

Best regards,
Krzysztof


