Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1B5606A31C
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 20:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hm2AGbww;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpzGBgBz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a3dIorm4P0T1Vkmu6R47KAw0xd0i2YdTJS5Gyqt5hDY=; b=hm2AGbwwk5dZy7GY2PIEzMcotk
	zYDfgwQ6VF8Cq6qVpUu7yuZXgL7hNGnMOaU2QRc2JFA9tHqH0n9/XwmTp6Pi28IVKjnQQpNhPCp6q
	ro7XcXvljwOdOgT2PTKOS8NWDY4YpUNfQgG1GntZK9waOj7Xcrz1DIHIwhz1WdYAX512of8BSBRDT
	1kCriEs1KQ6GGLIInR450E++Q5kDbwY2NPuIWGEGbcqNN4+iXktopTAXTtVVuSqB8FN4WdbAFnBdK
	d3+a9+/7XLAf2Pv16hrHdQV9hyqG06Vmrx0X5p/HDtmzGu2EtYgGobOg/oxteLD2L0I0gwHhEvcT7
	x2xG3ueg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf0u-00000007A5V-2DtQ;
	Mon, 07 Dec 2026 20:08:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf0s-00000007A4k-2qZL;
	Mon, 07 Dec 2026 20:08:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF5F562437;
	Mon,  7 Dec 2026 20:08:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639D71F00936;
	Mon,  7 Dec 2026 20:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674121;
	bh=a3dIorm4P0T1Vkmu6R47KAw0xd0i2YdTJS5Gyqt5hDY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CpzGBgBzoKYA7G91EAWRiSWmhgvOKaDU6SyI56kEz5AIYOeFquaS/e2lEWiYq6EuN
	 d1/X10vTjAISsgx+XhColCFJrwvLTH2ezpqh5eY5HHCbaICb73LBas8NmBuJxTTVgD
	 FP1iPb6qmcX1W15nctdi2bdZvsxACnIYMj9HTunuxpREDFMrBX8utLisf7XzGaZ+oi
	 K1Vu10EYZXoOlsJXOJmbTh93uv3MMb5NRy+hiKn9Yz8/w0yRPdcf3fNiqLoryveGgI
	 75aXw3C5dYgn4bAG/sXh+F2AR7tBYE8/2bofEmHtXehJ9evOrDml0/nZN5CJG53wNR
	 SoZYCwK8Fep2A==
Date: Mon, 7 Dec 2026 14:08:39 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org,
	Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Mark Brown <broonie@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Leilk Liu <leilk.liu@mediatek.com>, linux-kernel@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Benson Leung <bleung@chromium.org>, chrome-platform@lists.linux.dev,
	linux-spi@vger.kernel.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>
Subject: Re: [PATCH 4/6] dt-bindings: arm: mediatek: Add Google Tarkin
Message-ID: <179667411857.2990992.13676821538178990535.robh@kernel.org>
References: <20261128141443.13065-1-sinha.aryan03@gmail.com>
 <20261128141443.13065-5-sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128141443.13065-5-sinha.aryan03@gmail.com>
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


On Sat, 28 Nov 2026 19:44:28 +0530, Aryan Sinha wrote:
> Tarkin is a MT8189 based Chromebook from the Skywalker platform, sold by
> ASUS as the CM1405 and CM1406.
> 
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


