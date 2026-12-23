Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37775606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 13:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jm3Sa6tP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGBuwoVt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ViySeN8pk6G+BSMYR2lT3t295/00ItD2+HRSaA064Fk=; b=Jm3Sa6tPxUxXGe8jMr70UuPkqE
	VHfFuhoVjhGpSuCe/v8ojRH3saKQreRNeq/YLiK3agiOz59qkWyKBQzr4ylqnVQVNUlvdCqC3AP+W
	dBt+KMl7hS//mFq4dqAfAmvsz+SfW7BEnQFAVnpXlIJCShEqG/HE3cHRLgSQV4NKe+TKCZstns0nX
	8vpCsbr36n/PNYlcmwzLFdEiyzVTWDoFL6Xl6FtO1vB3kDOaVdtRGuN8UhxvQ8sx4RlBAA8y1dLaL
	fbjTmYeLZbQg9CRfrUovMQS7qba1KcsEM8nWlqT5bBfSomHjWFnAnnv52XR6P8xRtuDI0UZEYiCem
	T6bGUOpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM7Y-0000000DRYP-3xQK;
	Wed, 23 Dec 2026 13:11:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM7V-0000000DRXk-2ywh;
	Wed, 23 Dec 2026 13:11:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5B8F61CD6;
	Wed, 23 Dec 2026 13:11:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561421F000D9;
	Wed, 23 Dec 2026 13:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031464;
	bh=ViySeN8pk6G+BSMYR2lT3t295/00ItD2+HRSaA064Fk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XGBuwoVteRYHlBu8XmKr3bbadqvZ5Q1zTL1t7EPPwa30NNvDHQYmPzZsepN2ucZMU
	 78pA7Syv6dLhIBi0TlvCswOlM1i0m89q6MaR29PsVe2QZ2MVEg0qiLoNCIalo9yIyQ
	 GxzGmQFXFv9DWixHxA2urt+URoFLOlMqy1X+AfRd27DVlvKMURVPr5W7nS4TVg7ZOw
	 +k7Z4iUT1svZhTKFMqVtCMVt3+7pJp2hizwQmMx4iyay/GYOZJ1zb8a57VCeInOulL
	 PHEYXFFCmzx97QSCobp1uPDXXK25mul5y/VUroAKCz6+W/Y78/+Ar10bewWarjKmmE
	 tbO64O/pCAQww==
Date: Wed, 23 Dec 2026 18:40:55 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hank Liou <hank.liou@mediatek.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Chun-Kuang Hu <chunkuang.hu@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Markus Schneider-Pargmann <msp@baylibre.com>, 
	CK Hu <ck.hu@mediatek.com>, linux-phy@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] phy: phy-mtk-dp: Suppress sysfs bind/unbind
Message-ID: <ayvINtKHfSm1n5IM@debian>
References: <20261127-phy-mtk-dp-suppress-bind-v1-1-eb64c6e39240@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261127-phy-mtk-dp-suppress-bind-v1-1-eb64c6e39240@mediatek.com>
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

On Fri, Nov 27, 2026 at 02:12:56PM +0800, Hank Liou wrote:
> mtk_dp_register_phy() registers the "mediatek-dp-phy" platform device
> as a child of mtk_dp and caches the struct phy returned by
> devm_phy_get() in mtk_dp->phy. The PHY driver still exposes the sysfs
> unbind attribute, so root can unbind the child while mediatek-drm-dp
> stays bound. devres then frees the struct phy, and the next
> phy_configure(), phy_reset() or phy_init() call from mtk_dp uses freed
> memory.
> 
> This was observed on a MT8188 Chromebook running a ChromeOS 6.1 kernel:
> after unbinding the PHY device from sysfs, plugging in a DP monitor
> panics in phy_reset() from the HPD IRQ thread.
> 
> The legacy PHY device is only created and destroyed by its parent, so
> set suppress_bind_attrs to drop the bind/unbind attributes and let the
> PHY go away only together with mtk_dp.
>

Sigh! Someone needs to fix the mtk_dp to use OF based PHY lookup.
 
> Fixes: f70ac097a2cf ("drm/mediatek: Add MT8195 Embedded DisplayPort driver")
> Signed-off-by: Hank Liou <hank.liou@mediatek.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

