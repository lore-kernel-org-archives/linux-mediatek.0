Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18C1606A336
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 17:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VYrj2sHK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYxbi9+j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UTsMHTMwj6S2Xv6GTcP/1CuWgO0FbTQfLgkemG1A3Sg=; b=VYrj2sHKE7NnrIiVRB+BxcFBac
	cX8zA1c4mewIWqYuz0b3sgop6gSsV6KoZcnrOiGw41FPhxDtnVnd5NcyRJkh+ihSk2h0gDBmU217L
	yaJ8OHLqSeU5Pnil8k75hPvPCVzDUWqdKWr+RC0HMgSGdySDukezSY5J0mcPTO3N0qkwgLByp5Q8V
	CO3hae7O3ISeRL68StdLCgYKfj2pjACLe1nTjoOmGgCSGqNk/LKhNcYGlmR/h6l2q1scA8g35aQZ6
	rGJHtjjb6R+yjFxVcv+NXFYLPsKHcyzykjSHArJTVWI3k/wxuhFH4E44UTKw1NHjj43P+h3hM6hwV
	7yE4nVMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacgy-00000006ib6-1JqL;
	Mon, 07 Dec 2026 17:40:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacgw-00000006ia7-2zZV;
	Mon, 07 Dec 2026 17:39:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 303364038E;
	Mon,  7 Dec 2026 17:39:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32ED1F00936;
	Mon,  7 Dec 2026 17:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665198;
	bh=UTsMHTMwj6S2Xv6GTcP/1CuWgO0FbTQfLgkemG1A3Sg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AYxbi9+jvZOmLgNsWb+ecBC9DBKqL1zhDpe/iN6cOKEeUlln6mJK4Nu6KIgijq2B8
	 /9R+0fjvyS49B3A8yh/yxe18ZKsTv6ZoVL3sJHv4fy0pU5ITMQnh66WqrdpuCUIWIz
	 80Gr2VyLTF/BVH6hGKy6XzjJpAwsIPHE9JruReTQw+oRIYBzWEQ4Jpf29vm+loIOkm
	 ra9ZeTfpPJxWiJv71yeo2pPdAQGbRuIIC5NuG1g+X5IX/hKd/ghNuIg1EEM3NT+rYv
	 nKRtWjSqCvDY9LbNswiPOmWi4PAlpojA9C4+xANfiTlP2vf2ktqfTsnQ5r1iYU81SH
	 c5bGYmsC5y3uA==
Date: Mon, 7 Dec 2026 11:39:55 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-mediatek@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sean Wang <sean.wang@mediatek.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 5/8] dt-bindings: interrupt-controller:
 mediatek,mt6577-sysirq: add mt6768
Message-ID: <179666519538.1400890.16393059414907878576.robh@kernel.org>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-5-abc364a2447e@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-6768-init-v1-5-abc364a2447e@protonmail.com>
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


On Thu, 26 Nov 2026 14:39:58 +0200, Roman Vivchar wrote:
> Add a compatible string for the mt6768 sysirq that is compatible with
> the mt6577.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../devicetree/bindings/interrupt-controller/mediatek,mt6577-sysirq.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


