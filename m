Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FD0606A336
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 09:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PHBuRgKW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjou/iN/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TblnFGDe9OSk9ZxIerIvjPhNnK37wAb1zQPx/Y6Y/Mo=; b=PHBuRgKWHq2HSOeyN+UVNb0gsS
	D73ai0O1npOipjk4ZB6YShdA5+L01f5W7+cITbQDZV3JZ39G0Rj0H9cCVt8a/yO+qBMRqz8S51yPW
	n0dASxkItsifqhFNsn1wisqMTm3GQaW7n54ie4O1vir5NJ2bNMnF4tB/354+XB/OWOE59OOj9eSq3
	odeQ4BDaKxlCsGpUXwqswaUE+ejeFuDiYKbb8qgiCwBMqDwV9l81Ze3D0dZ5ODkSOXlXblWiXNz2n
	TP5Gfr77mbZ5mnFd56YJj8wQP9oX7Jcu7xiEpOC+TRlcGJCUuzNlcLS1UyL5/2ncaL71dTXFoNkDG
	Bc+Yixuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaZ6-0000000EOE8-3Ujp;
	Thu, 10 Dec 2026 09:35:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaZ6-0000000EODY-0Fsw;
	Thu, 10 Dec 2026 09:35:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 844EB4456E;
	Thu, 10 Dec 2026 09:35:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F3491F0092B;
	Thu, 10 Dec 2026 09:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895351;
	bh=TblnFGDe9OSk9ZxIerIvjPhNnK37wAb1zQPx/Y6Y/Mo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hjou/iN/mqCKJshD+DnQ+8wbRM+RH4cTn+ePqWv8QtPrH+auHSZb5Xx6wg3o0Ou7q
	 L80tF056MyytWNHnh4UZp91kqcRKtRtxd6uP3qzJXhngiaT2iaQA/RPho3sovucRKQ
	 q49HRPLwso+G9jz09Ek/3kca/RCg2m6rg2Aph/t6YXt0k2ZpmxzJk4q1ZzuqCl+dV1
	 3hSx0FIQT2T+0+LAvh41+dgt7zsQAY9/wQYfJCkXa0vq1QQcW8dlURuG2vpdGucyZl
	 lVNUeWDYLQmMoqSn0iAs5dc/VA4ygk7JJDLA3XWJ1bnBOLAftYqHH38G6xnbELYFbe
	 lZVv93EagSI2w==
Date: Thu, 10 Dec 2026 10:35:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org, kernel@collabora.com
Subject: Re: [PATCH 1/2] dt-bindings: power: Add IDs for MediaTek MT8196
 Ethernet domains
Message-ID: <20261210-glorious-tangerine-narwhal-3e8028@quoll>
References: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
 <20261203-mt8196-net-pmdomain-v1-1-5a2afa7a2486@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203-mt8196-net-pmdomain-v1-1-5a2afa7a2486@collabora.com>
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

On Thu, Dec 03, 2026 at 03:37:11PM +0100, Arnaud Ferraris wrote:
> Add the missing power domains for Ethernet-related IPs in MT8196.
> 
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
> ---
>  include/dt-bindings/power/mediatek,mt8196-power.h | 3 +++
>  1 file changed, 3 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


