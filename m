Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727B960A2610
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 10:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yoB41hJe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hl6UGycc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QSBHfHsp4iL8Tx3GJ+30TipKNdXyGSoG/RyKqDGifhE=; b=yoB41hJe/Xup09V3RKZ/F6Cv2W
	CSIVM5sa6opObU0jMqM1M1I1vyVLzeV+sZq5j8zv6GES/HRYIpsHxceg4vV7L1vstO9dszHtRMi8D
	Gh1/oeEeu5wvillMb8QKgI5ftvHvwBwC2vklpDpBgGGywpvhE87r6H8eZcDp0PpnVNtwQC6DjeoRE
	4/Q9cobExi9KlF7bDfX6PRvuPBhu+bosTk9vrn2sMBZXbEPCupUB9AiiJ3lXvxrLX2OP/+vXAOVyF
	gI/9paO3fRLFsD8bY9WMJL2LRKXnWHEiAIB5kkVLJC2ebrhGguIsnPZqAR57OF7OXQgxitX7RcZNM
	M+9XQpQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxXu-0000000AS8r-0Uui;
	Tue, 22 Dec 2026 10:56:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxXs-0000000AS7g-2CSE;
	Tue, 22 Dec 2026 10:56:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 36F0944F24;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E5E81F000DA;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=QSBHfHsp4iL8Tx3GJ+30TipKNdXyGSoG/RyKqDGifhE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hl6UGyccnm+GnQ0YaEM3UKfvDkpvYoJe5Rxp78NdU4HOHZaLusNg/pHPvy16J0zho
	 03Nfq1oafoEhyuq2nWRYeC/Oy1uKU/rqafaO+/g7UPPc0+r80s9hU07TEhLSBDofFW
	 B9aOpO+UMCIbZvy0Ih/IKTQ5iw1qEnS5V7FgABzSRFg5lEaJZ8ezaig0bYT74hIh0A
	 F/iLl1yVngcC+6S/D/Dmk63eizxmYVVbp/nIPg9b0k1HbdJM69M7pJbh8+ceDaoOvR
	 gX8LYgfQgBD2p18uc+ub7//ezwM5I0wo1KqgOZOkQpWPFznlAPRU1U22l00pgvk+EY
	 PTt6ZYvWHtg0w==
Date: Tue, 22 Dec 2026 11:56:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
	Matthias Brugger <mbrugger@suse.com>, linux-mediatek@lists.infradead.org, 
	Conor Dooley <conor+dt@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-pm@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev, 
	linux-kernel@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH 2/3] dt-bindings: power: mediatek,power-controller: add
 mt6768
Message-ID: <20261222-silent-coyote-of-chaos-fb3678@quoll>
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-2-290fc3556bfb@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-6768-pd-v1-2-290fc3556bfb@protonmail.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 16 Dec 2026 22:31:13 +0200, Roman Vivchar wrote:
> Add compatible string and binding header for mt6768 power domains.
> 
> While here, convert mt8183 to explicit schema with INFRACFG and
> SMI_COMMON access-controllers order and group with mt6768.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../bindings/power/mediatek,power-controller.yaml      | 16 +++++++++++++++-
>  .../power/mediatek,mt6768-power-controller.h           | 18 ++++++++++++++++++
>  2 files changed, 33 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





