Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9C8606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 14:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L4HfdkRz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBqUsUgO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LXm2xswHonivIQuR7VJE32CZUoABP/vsueApD5dtJnw=; b=L4HfdkRzn8gJZVKfGJ01ZTYUZ2
	45EUNGyfNkIkaZzPtaOCSewidrlr/rjpl6OgfjHEPkHTS448ItRUkyTuUQnxNp++B1kgynhbwYhNI
	vu5F25bwkHb5SpjL8Vb+Ye2JzOJRNMrzaHAxGzS33vkwdb0jdj/9+pv2gQpfK2a3vcg19axEwLLOz
	wlim32bvyp50DwWhT8GNOzAP6wnqpYQFrJfE1hacEA4cwK1uoQHmZqeVaRaYSRc5tp3SXNkHtzssE
	5Fh7wpsUHAVMSLpBkGQVj97X7r0nO0EURb4/BAs1BjU4EooPtkTrrcetagtCPOpm3a6zoX7gGSaLm
	OQf6we0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN7E-0000000DbWa-2W9p;
	Wed, 23 Dec 2026 14:14:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN7C-0000000DbVb-3XSH;
	Wed, 23 Dec 2026 14:14:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 34C1F61F6C;
	Wed, 23 Dec 2026 14:14:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9AA1F000DA;
	Wed, 23 Dec 2026 14:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035289;
	bh=LXm2xswHonivIQuR7VJE32CZUoABP/vsueApD5dtJnw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oBqUsUgOtBd+6Np+L/ypDAtGpgjTU68mryPnyXMRu1/3Hpkt7HZAY1onEdQyOVYaG
	 majxVZHiM+TqLEELuS4B1NkFYAHYXWFFcel9J2HzD0VML5TsIh2UyIXeiRett9vTL7
	 6AsqYxSOF6W2GFO7GiMCNXt+jNrL8t4pdjKlOlSxDjcOnPZ7HUULESIg81VSl3FVEO
	 Ac+pEztM7d74vY6AyXvwTCA870YYzACLp+WfjUtnV66CgSBv4TuUsB0tUmkiESSjvl
	 HdnjRDZ8jHlTyyi1f+ufiRQRXoOlAxHgYTumJMl/KYyS79BanyehZ1WGQA+0ithxT8
	 z+p7aPUKnqJvg==
Date: Wed, 23 Dec 2026 19:44:40 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: chunfeng.yun@mediatek.com, vkoul@kernel.org, neil.armstrong@linaro.org, 
	chunkuang.hu@kernel.org, p.zabel@pengutronix.de, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: mediatek: dp: select REGMAP_MMIO
Message-ID: <ayvXAk3qpo7eAMG0@debian>
References: <20261130133459.85739-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130133459.85739-1-hppiscas@163.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:34:59PM +0800, Pengpeng Hou wrote:
> The device-tree probe path creates its own register map with
> devm_regmap_init_mmio(), but PHY_MTK_DP does not select REGMAP_MMIO.
> The legacy platform-data path receives a regmap from its parent, but
> that runtime alternative does not remove the MMIO initialization
> reference from the driver object.
> 
> Select REGMAP_MMIO so the PHY driver has the backend required by its
> device-tree probe path without relying on another driver to enable
> it.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 5cba2e8177fa ("phy: phy-mtk-dp: Allow probing with devicetree match")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

