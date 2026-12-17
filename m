Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DEE606A337
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 07:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ufdC8Xue;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mk8OUoRL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yu8QY/HS2nOiryKwr6UEwrZMau7SxE+ZqiNqxyHPYDA=; b=ufdC8XuepBOx20pQMaJ0G5uke0
	DblkwloQv/Ir5RPdfjQqBIGk4Yugehy6ESwV/x45tGy8nYRFMVtJAXBSX2w9p95zJuVGmOn/25y6G
	XgW62MPwzZ4BT886H00kXwaA90Z/FRyshU15vz7tXS8eD4aJoxlbJtVqhqNJFoONXZSPCTrZa35Z0
	oHh0UBU9vEXnp0XDDQ8TR+5VOO/y1wnr5jkJ1gZ+1Hy93tQiDUu2PAPCtwWP1k64pNa7Ys57+xchx
	vXVO0W9JRcQMnXXA7JxM7r0XJE3Z2Tgw+i0fW6AzW/WezJdOlRCtuj/rR2Oxgj8jGqDC8tBF51OyO
	rfwowz1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5vu-0000000Fxzt-41nR;
	Thu, 17 Dec 2026 07:29:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5vt-0000000Fxzf-123j;
	Thu, 17 Dec 2026 07:29:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A340F60E93;
	Thu, 17 Dec 2026 07:29:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A910C1F01564;
	Thu, 17 Dec 2026 07:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492584;
	bh=Yu8QY/HS2nOiryKwr6UEwrZMau7SxE+ZqiNqxyHPYDA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mk8OUoRLwTIUySlJcoRqSCRrF7BLa5OM7ZV2Gn0GS0IhDPPV7Opt/0LhGK+Wayvg8
	 YdPSwb9w5LGqyCIjuyfCMVvkAHww9erWJK/93lxVadM3CFXPT0rlCTQLNKi3RFIz5J
	 g6zUM3+MuXa/zswZvpf+bM4xHb43vwYYNhiUr9OYaC8EinU6UseBLI0zNBUQXyGY4+
	 QHxDDwwmyC1V7cLsanLZxPPnMF9BcpFu9L/U00S1PtbAQGpTj9bEYxFcdn01YhQYLu
	 z757H9FJK2N3rwXDsVeGNOZ9O5A7EQ4Nctay9wr1OQEaf8epGNguOtT9FaHSOyCOrN
	 ugVfYf1MmIeHA==
Date: Thu, 17 Dec 2026 08:29:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, 
	Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: mmc: mtk-sd: add mt6572
Message-ID: <20261217-cryptic-tangerine-taipan-0db664@quoll>
References: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:54:00PM +0200, Roman Vivchar wrote:
> Add compatible string for the mt6572 MMC that is compatible with the
> mt8135 IP, but doesn't have a source_cg clock input.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


