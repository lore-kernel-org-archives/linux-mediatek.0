Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B620606B41C
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 16:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=irtEheG8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJrIn7U9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WZpzfB6b5vj+JW+Ixl+Tk5cjvd7OEUL00LX76YIlKzQ=; b=irtEheG8EcGV0sEciPg4QYaPrV
	Y1NG3LintZsN0vD0I8qTfNq8ByA4sjM2ZUeMNu/76gN+iyFuRAhVYFHfM1+aJPfwnSBGZn66TOv1w
	E/p0meQ6JIk/fb6BXuj4D0YllxsAIqrURNy2mOX1MrA7AAQjS25a+E5a7cApl0cP6yGuExllO2xM2
	cbtH5vDNhlHAfP6UoTrhuyCYD6VfQsWTCd0ou/Y21fGoOCPdwYETr7Ctjy8MHvIZsuTiS1kny7Jg8
	gApsnIkkcl5jd3WZXd0PvpLEEEUy+gatOfaAy2aK8hR7aCcPYyeK+J7ib0Xn+873HMrLWyfGPxekX
	zZsZv1uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxf0-00000009X7J-3YKt;
	Tue, 08 Dec 2026 16:03:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxez-00000009X6j-0K2c;
	Tue, 08 Dec 2026 16:03:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 87D7F4070E;
	Tue,  8 Dec 2026 16:03:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA9A21F0092B;
	Tue,  8 Dec 2026 16:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745800;
	bh=WZpzfB6b5vj+JW+Ixl+Tk5cjvd7OEUL00LX76YIlKzQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cJrIn7U96iXPAr7e94mmKmH4giV5+UNYd1G4gkdem7DSjdHn8trh6aGpiu6Q2E0vf
	 qxzrQnHYVOI49IiWlZPsXMcoOrqq9IhMmAPtjDWgBwP0g+Eunnowev7n0tAYflPZIv
	 jTVy/pteaXQ2eBem+ZVcI+he9pkOR98gW21WfFZlK7kmHqD/rh+ZJ3RZe+xbUmQYWt
	 TSYWJtOiq4+H5U6y84JOQIdwBeLmWPBl1TD5kgHAybp94yMKhaj1kWaLNJ3XPkEihF
	 0dByxMQ1uLnJHzMoSy9QKhDRtWxXUpcCm7RYGtJfsT5giUrP97wC4i+UCBCsx+ByGS
	 c67CZ2NKdJiJg==
Date: Tue, 8 Dec 2026 10:03:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: linux-mediatek@lists.infradead.org, Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	kernel@collabora.com, Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH] dt-bindings: phy: mediatek,xsphy: Add support for MT8189
 SoC
Message-ID: <179674579768.429712.13868961360710636282.robh@kernel.org>
References: <20261201-mt8189-dt-bindings-xsphy-v1-1-e56506d0ab47@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-mt8189-dt-bindings-xsphy-v1-1-e56506d0ab47@collabora.com>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 01 Dec 2026 08:53:01 +0100, Louis-Alexis Eyraud wrote:
> Add compatible for XS-PHY IP found on MT8189 SoC
> 
> Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
> ---
>  Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


