Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F38C606A696
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 10:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PwLmVBwU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQqdZ7D8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kvNZWRGqxlo/UUKDb8vxhA4juFCNhAmuaF7/ENjhVdM=; b=PwLmVBwU9HH15BwI3/p525nBrQ
	42//Sh9aOU2Txgao9h5ncYKB4H35fZPCap9I+jPuQRgLFsXgOO9780cgQNW90uk9obuqXjujm6E2p
	UEFdJ4/mdvXtmNuAtyNkKSuHIQE8U2Oi68HpO/CEVhvzs59foXNnJpPYexwumDoNI4lRTY3ITN0wf
	+N/emNfAPE2IMxa6llmb5iNWGGNIkvVg1uhHYtQSwz2B2/cEw771S+fqXPP8p3HeKXDCoGWyRu1zC
	zgcNrzhDCURqjC4nYTt35BYsEhhXbnCBme6g42Ingg/umpXAmj9tQL+IUIigeXv5Vz404pbWZSJTD
	658Snadg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvvP-00000002KM0-00UL;
	Sat, 02 Jan 2027 10:01:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvvN-00000002KKp-0MHs;
	Sat, 02 Jan 2027 10:01:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D530B438C5;
	Sat,  2 Jan 2027 10:01:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A88C1F000CA;
	Sat,  2 Jan 2027 10:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884080;
	bh=kvNZWRGqxlo/UUKDb8vxhA4juFCNhAmuaF7/ENjhVdM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oQqdZ7D8vkn5C3HfNieALagYuFs0WBcwWjlSSv30ryGzCFc+S/xfwo7RMJe1W4k0k
	 3Rhduc8OzHITmDgMKY2gw1xmc33yeDnuGHuJT5qlz7xvbxxKeyvS3VL4+hNg5NQnAC
	 W+moTdfn1SLDKCTMzPCrKMKmhEolHdmrh+ZazVjG0rfMUbg+1oSVoeTiGUH+Lm/hQw
	 +n67jEYl8GpKkswIxAGYzABqUvg0rP9Fp+jx4YSzqEYpWPg+VYpnXgmB/P8q2RJnG+
	 VBouXF+itENfcYMHjWJvULM6DXMfzlYd6OB4dSG4/Yy4sGiw2DNPYxUeeOs+4eMoy+
	 LPfBeICI6tiAQ==
Date: Sat, 2 Jan 2027 11:01:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: linux-arm-kernel@lists.infradead.org, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	Thomas Gleixner <tglx@kernel.org>, linux-mediatek@lists.infradead.org, 
	Radu Rendec <radu@rendec.net>, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>
Subject: Re: [PATCH 04/10] dt-bindings: interrupt-controller: mediatek: Add
 MT6763 SYSIRQ
Message-ID: <20270102-lean-bronze-terrier-bb78ce@quoll>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-4-5511d03af302@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-mt6763-initial-v1-4-5511d03af302@erikinkinen.fi>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 01 Jan 2027 01:45:56 +0200, Erik Inkinen wrote:
> MT6763 splits its interrupt polarity controls across two register banks.
> Require both ranges, as on MT6797, and use the MT6577 fallback for the
> common SYSIRQ interface.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  .../interrupt-controller/mediatek,mt6577-sysirq.yaml         | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





