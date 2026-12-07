Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1D5606A68C
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 14:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cPlsgptD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+7gO8eM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ld1v0f94SGQjUUxW2YzRej/OgE/6JgjQrxFT6erXz6s=; b=cPlsgptDy+hwiNxF/WKRo/TN8k
	oVfsSGbdiRZh2K0WNMIkOTZ4GtuJy624VOs8J3abSwMySKQ+tcGP0gESdW+DXqJwknE/8KW+PsmVz
	aHvRlvE+7Gguz/7p3GhOIr6uhusdFpTZAU7Zm2qf/91U/Co+ZgoS8HK8D5ME9SryjxwGIBD5KFSn9
	Z+/jZEbRt5sIpefFcl8bvEsHMC8DPT+ZUG8geJSTA5mLvI7bia+1RdFnFGRDl9r14CwWkQm5jy79V
	Xh6+cC0aV5/ryV8bb6+fHmLcVpTBlRHXJEVMUcS2HYRjHlMraq+P5Wvq/P5/M0mV5iljods1S/iyp
	xaQv0Xxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa9w-0000000663Y-0haN;
	Mon, 07 Dec 2026 14:57:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa9u-00000006633-0QGI
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 14:57:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73D3D6220C;
	Mon,  7 Dec 2026 14:57:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB76D1F00A15;
	Mon,  7 Dec 2026 14:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655461;
	bh=ld1v0f94SGQjUUxW2YzRej/OgE/6JgjQrxFT6erXz6s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T+7gO8eMhmQOc6+MUr43zvF85P3GVuur2ppN53LPJsf6I3IDpAw1Py4KicYfaXzR4
	 d9NtbkRrvAeCGj24QaN5/pBIcB5WoI41IvaSkynR4qbTj3+36jocThKHmW4ckTgV6k
	 KVHXhmWLh6G3X6tpKXdTXpZZ8YnxfNza6yUlpR0IU2065/Huq/QWu9w2C9oM5sI+yZ
	 i8042OwP4tLjnUWEmLWtiOoCCw6HE/rI6Yzvhw1OnUz34LMvle5pE/KLTVRsZU0GeZ
	 LAaEk8TbZHP5l1lpIVbSShiMBZxBuELq3ufSLUirgpJ2I69uUFBhFIVZcinVLrVCwb
	 l3vTqOOMvYEVw==
Date: Mon, 7 Dec 2026 08:57:39 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org,
	Linqi.zhang@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>, lei.dong@airoha.com,
	devicetree@vger.kernel.org, zhengping.zhang@airoha.com,
	Rajeev.kumar@airoha.com, Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH] dt-bindings: pinctrl: airoha: limit the conf pins to the
 largest pin group
Message-ID: <179665545861.4059333.10840026354012781294.robh@kernel.org>
References: <20261124100746.3887616-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124100746.3887616-1-john@phrozen.org>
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


On Tue, 24 Nov 2026 11:07:46 +0100, John Crispin wrote:
> A conf node holds the pins of one peripheral. The bindings allow as
> many pins as the SoC has, so a node can name pins that do not belong
> to its peripheral.
> 
> Use the size of the largest pin group of each SoC as the limit: the 17
> pins of pnand on the AN7563, AN7583 and EN7581, and the 8 pins of
> pcm_spi on the EN7523.
> 
> Suggested-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: John Crispin <john@phrozen.org>
> ---
> Follow up to the review of the AN7589 binding [1], as offered in [2].
> The numbers are counted from the pin group tables of the drivers.
> 
> [1] https://lore.kernel.org/r/20261116-resolved-riot-c6a310bb2d8c@spud
> [2] https://lore.kernel.org/r/e20f708f-ebfe-4dc0-a64c-1590fdf608f3@phrozen.org
> 
>  .../devicetree/bindings/pinctrl/airoha,an7563-pinctrl.yaml      | 2 +-
>  .../devicetree/bindings/pinctrl/airoha,an7583-pinctrl.yaml      | 2 +-
>  .../devicetree/bindings/pinctrl/airoha,en7523-pinctrl.yaml      | 2 +-
>  .../devicetree/bindings/pinctrl/airoha,en7581-pinctrl.yaml      | 2 +-
>  4 files changed, 4 insertions(+), 4 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


