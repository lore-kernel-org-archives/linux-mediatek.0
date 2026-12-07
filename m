Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8767D606A330
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 20:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KwjFBigi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4snfNqT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rL3fCRTMOpVZK2tUrISIZKThIGjYTS9I+pg3v0LCTXM=; b=KwjFBigiiYrhvmE5A149kgOZSO
	A/z18ktkgRc15PSBJP+zyHY4rFHvp9N0KULsdVQDBuflfcizjEqZjS7rIBGQCHBsBCubNxnOt2Dj1
	lygu+ogjyDxKS+na2cDOx+XsrY78SCwq9Var3kQwEnRDjdGavi+UK0zMiGtOcxGjHcyR7yBL/OQmZ
	f20KEAYZIuAVONNZd4FjLRkMMwd/bgvIRzVWabCDszlL54OBLu7LlmMItoixrCiXJiIZpshf4DqWO
	RppS8L33sgY42Nro17QCjOzFXYX2cAa8w8E5O8/c1XEZPZZoamcLUqjjDZKpRL0TxdHY5QmfxGp/z
	QMSqajZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaezn-000000079nH-3rlb;
	Mon, 07 Dec 2026 20:07:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaezm-000000079mw-3zep;
	Mon, 07 Dec 2026 20:07:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3FAA5406A4;
	Mon,  7 Dec 2026 20:07:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E50611F00936;
	Mon,  7 Dec 2026 20:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674054;
	bh=rL3fCRTMOpVZK2tUrISIZKThIGjYTS9I+pg3v0LCTXM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k4snfNqTF7aBSOwRQFPimCGR6am0pUsjGw6nSqY4WpTzfQVpocwI0ZlFb9hcurdyY
	 QhzZR28pWGs+vQLFIVBRVHq24uD22LUrD3heyppU0HiIEEF40dL+SIzVrvZNnVTbQa
	 a0tF543O0V3pG4F53s3YYRJzwFe1nGcTsIgZ8YDj/joSEK0JSD4fvc2mK0NW3GZm5f
	 WmJFeEZkGuXmPLqgkPCEmXzX4NfLg16MbEDibZnTAyDQwN5LxuZd3h1/uYQh6LwgQB
	 NvApAAk272GxfSlbxnD8gWtKPjGXEXYpr6HFoILmVUF96Xp/6ToRxzt8d3Y0GPJ+Kp
	 2zcwsX3k6ATsg==
Date: Mon, 7 Dec 2026 14:07:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: Leilk Liu <leilk.liu@mediatek.com>,
	linux-arm-kernel@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>, devicetree@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	chrome-platform@lists.linux.dev, linux-mediatek@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Mark Brown <broonie@kernel.org>, Benson Leung <bleung@chromium.org>,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH 1/6] dt-bindings: spi: mediatek,spi-mt65xx: Add MT8189
Message-ID: <179667405168.2988524.11060579767170820471.robh@kernel.org>
References: <20261128141443.13065-1-sinha.aryan03@gmail.com>
 <20261128141443.13065-2-sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128141443.13065-2-sinha.aryan03@gmail.com>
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


On Sat, 28 Nov 2026 19:44:25 +0530, Aryan Sinha wrote:
> The SPI controllers on MT8189 use the same IPM design as MT6991, so add
> the MT8189 compatible with mediatek,mt6991-spi as the fallback, the same
> way MT8196 does.
> 
> The vendor driver's MT8189 data differs from MT6991 only in not setting
> must_tx. That makes no difference here, the driver then just supplies a
> dummy TX buffer for RX-only transfers.
> 
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
> ---
>  Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


